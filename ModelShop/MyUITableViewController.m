//
//  MyUITableViewController.m
//  UI_UITableView
//
//  Created by Powen Ko on 3/2/14.
//  Copyright (c) 2014 powenko. All rights reserved.
//

#import "MyUITableViewController.h"
#import "DetailViewController.h"
#import "MyUITabelViewCell.h"
@interface MyUITableViewController ()

@end

@implementation MyUITableViewController



- (void)viewDidLoad
{
    [super viewDidLoad];
    self.title=@"List";
    mData=[[NSMutableArray alloc] init];
    [mData addObject:@"HG GundamAN01"];
    [mData addObject:@"MG FA-Hi-NuGundam"];
    [mData addObject:@"MG Hyaky-Shiki"];
    mMoney=[[NSMutableArray alloc] init];
    [mMoney addObject:@"$154"];
    [mMoney addObject:@"$759"];
    [mMoney addObject:@"$458 "];

    mResult1=mData;
    mResult2=mMoney;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{

    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{

    // Return the number of rows in the section.
   
    return [mResult1 count];
    return [mResult2 count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{

    static NSString *CellIdentifier = @"Cell";
    MyUITabelViewCell *cell = (MyUITabelViewCell *)[tableView dequeueReusableCellWithIdentifier:CellIdentifier forIndexPath:indexPath];
    if(cell==nil){

        cell=[[MyUITabelViewCell init] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
    }
    
    NSString* t1=@"";
    NSString* t2=@"";
    NSString* tstring=self.mUISearchBar1.text;
       t1=[mResult1 objectAtIndex:indexPath.row];
    t2=[mResult2 objectAtIndex:indexPath.row];
    
    
    
    cell.mUILabel1.text=t1;
    cell.mUILabel2.text=t2;
    
    
    
    return cell;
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
    }   
    else if (editingStyle == UITableViewCellEditingStyleInsert) {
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


#pragma mark - Navigation

// In a story board-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if([[segue identifier] isEqualToString:@"ShowDetail"]){
        NSIndexPath* t3=[self.tableView indexPathForSelectedRow];
        NSString* t1=[mData objectAtIndex:t3.row];
        [[segue destinationViewController] setMDetilString1:t1];
        NSString* t2=[mMoney objectAtIndex:t3.row];
        [[segue destinationViewController] setMDetilString2:t2];
        
    }
}

 

-(void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText
{
    NSString* tstring=self.mUISearchBar1.text;
    if([tstring  length]>0){
        NSPredicate *re=[NSPredicate predicateWithFormat:@"SELF contains [search] %@", self.mUISearchBar1.text];
        mResult1=[[mData filteredArrayUsingPredicate:re] mutableCopy];
    }else{
        mResult1=mData;
    }
    [self.tableView reloadData];
}











@end
