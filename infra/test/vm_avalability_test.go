package terratest

import (
   "context"
   "fmt"
   "net"
   "testing"
   "time"

   "github.com/gruntwork-io/terratest/modules/terraform"
   "github.com/stretchr/testify/assert"
   "github.com/yandex-cloud/go-genproto/yandex/cloud/compute/v1"
   ycsdk "github.com/yandex-cloud/go-sdk"
   "github.com/yandex-cloud/go-sdk/iamkey"
)

func TestVirtualMachineAvailability(t *testing.T) {
   terraformOptions := &terraform.Options{
       TerraformDir: "..",
   }

   terraform.InitAndApply(t, terraformOptions)

   vmDevName := terraform.Output(t, terraformOptions, "vm_dev_name")
   vmDevAddress := terraform.Output(t, terraformOptions, "vm_dev_address")
   vmProdName := terraform.Output(t, terraformOptions, "vm_prod_name")
   vmProdAddress := terraform.Output(t, terraformOptions, "vm_prod_address")

   assert.Equal(t, "dev-vm", vmDevName, "Dev VM name does not match")
   assert.Equal(t, "prod-vm", vmProdName, "Prod VM name does not match")

   assert.NotEmpty(t, vmDevAddress, "Dev VM address should not be empty")
   assert.NotEmpty(t, vmProdAddress, "Prod VM address should not be empty")

   ctx := context.Background()
   yc, err := ycsdk.Build(ctx, ycsdk.Config{
       Credentials: getYCToken(t), 
   })
   if err != nil {
       t.Fatalf("Failed to initialize Yandex Cloud SDK: %v", err)
   }

   computeService := yc.Compute().Instance()
   instances, err := computeService.List(ctx, &compute.ListInstancesRequest{
       FolderId: "b1g0mf6se0nca77nu4tp", //  Folder ID
   })
   if err != nil {
       t.Fatalf("Failed to list instances: %v", err)
   }

   vmDevFound := false
   vmProdFound := false
   for _, instance := range instances.Instances {
       if instance.Name == vmDevName {
           vmDevFound = true
       }
       if instance.Name == vmProdName {
           vmProdFound = true
       }
   }
   assert.True(t, vmDevFound, "Dev VM not found in Yandex Cloud")
   assert.True(t, vmProdFound, "Prod VM not found in Yandex Cloud")

   err = pingAddress(vmDevAddress)
   assert.NoError(t, err, "Failed to ping Dev VM at %s", vmDevAddress)

   err = pingAddress(vmProdAddress)
   assert.NoError(t, err, "Failed to ping Prod VM at %s", vmProdAddress)
}

func getYCToken(t *testing.T) ycsdk.Credentials {
   key, err := iamkey.ReadFromJSONFile("../authorized_key.json")
   if err != nil {
       t.Fatalf("Failed to read authorized_key.json: %v", err)
   }

   credentials, err := ycsdk.ServiceAccountKey(key)
   if err != nil {
       t.Fatalf("Failed to get credentials: %v", err)
   }
   return credentials
}

func pingAddress(address string) error {
   conn, err := net.DialTimeout("tcp", fmt.Sprintf("%s:22", address), 5*time.Second)
   if err != nil {
       return fmt.Errorf("failed to connect to %s: %v", address, err)
   }
   conn.Close()
   return nil
}

