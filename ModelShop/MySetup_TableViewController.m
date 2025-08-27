//
//  MySetup_TableViewController.m
//  UITableView_Setup
//
//  Created by Powen Ko on 3/27/14.
//  Copyright (c) 2014 powenko. All rights reserved.
//

#import "MySetup_TableViewController.h"

@interface MySetup_TableViewController ()

@end

@implementation MySetup_TableViewController


- (void)viewDidLoad
{
    [super viewDidLoad];
}


#pragma mark - Table view data source
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if(section==0){
        return 2;
    }
    return 1;
}
- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section{
    if(section==0){
        return @"Name and Password";
    }
    return @"Setup";
    
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSInteger t_row=[indexPath row];
    NSInteger t_section=[indexPath section];
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"textCell"];
    if(cell==nil){
        if(t_section==0 && t_row==0){
            cell = [[UITableViewCell alloc] initWithFrame:CGRectZero reuseIdentifier:@"textcell"] ;
            ////////
            // UIView
            UILabel *t_UILabel1=[[UILabel alloc] initWithFrame:CGRectMake(5,5,80,30)];
            [t_UILabel1 setText:@"Name:"];
            [cell addSubview:t_UILabel1];
            UITextField *t_UITextField=[[UITextField alloc] initWithFrame:CGRectMake(80,10,200,30)];
            t_UITextField.backgroundColor=[UIColor grayColor];
            [t_UITextField addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
            [cell addSubview:t_UITextField];
            ////////
        }else if(t_section==0 && t_row==1){
            cell = [[UITableViewCell alloc] initWithFrame:CGRectZero reuseIdentifier:@"textcell"] ;
            ////////
            // UIView
            UILabel *t_UILabel1=[[UILabel alloc] initWithFrame:CGRectMake(5,5,90,30)];
            [t_UILabel1 setText:@"Password:"];
            [cell addSubview:t_UILabel1];
            UITextField *t_UITextField=[[UITextField alloc] initWithFrame:CGRectMake(80,10,200,30)];
            t_UITextField.backgroundColor=[UIColor grayColor];
            [t_UITextField addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
            [t_UITextField setSecureTextEntry:YES];
            [cell addSubview:t_UITextField];
            ////////
        }else if(t_section==1 && t_row==0){
            cell = [[UITableViewCell alloc] initWithFrame:CGRectZero reuseIdentifier:@"textcell"] ;
            ////////
            // UIView
            UILabel *t_UILabel1=[[UILabel alloc] initWithFrame:CGRectMake(5,5,90,30)];
            [t_UILabel1 setText:@"setup:"];
            [cell addSubview:t_UILabel1];
            UISwitch *t_UISwitch1=[[UISwitch alloc] initWithFrame:CGRectMake(80,10,200,30)];
            [t_UISwitch1 addTarget:self action:@selector(UISwitch1DidChange:) forControlEvents:UIControlEventEditingChanged];
            [cell addSubview:t_UISwitch1];
            ////////
            
        }else{
            cell = [[UITableViewCell alloc] initWithFrame:CGRectZero reuseIdentifier:@"textcell"] ;
            
        }
    }
    return cell;
}
-(void)UISwitch1DidChange:(id)i_id{
    
}
-(void)textFieldDidChange:(id)i_id{
    UITextField *t_UITextField=(UITextField*) i_id;
    NSLog(@"textFieldDidChange=%@",t_UITextField.text);
}

/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */

/*
 // Override to support editing the table view.
 - (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
 {
 if (editingStyle == UITableViewCellEditingStyleDelete) {
 // Delete the row from the data source
 [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
 } else if (editingStyle == UITableViewCellEditingStyleInsert) {
 // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
 }
 }
 */

/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath
 {
 }
 */

/*
 // Override to support conditional rearranging of the table view.
 - (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the item to be re-orderable.
 return YES;
 }
 */

/*
 #pragma mark - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 - (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
 {
 // Get the new view controller using [segue destinationViewController].
 // Pass the selected object to the new view controller.
 }
 */

@end
