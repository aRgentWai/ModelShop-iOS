//
//  MyUITableViewController.h
//  UI_UITableView
//
//  Created by Powen Ko on 3/2/14.
//  Copyright (c) 2014 powenko. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface MyUITableViewController : UITableViewController<UISearchBarDelegate>{
    
    NSMutableArray* mData;
    NSMutableArray* mMoney;
    NSMutableArray* mResult1;
    NSMutableArray* mResult2;
    
}
@property (strong, nonatomic) IBOutlet UISearchBar *mUISearchBar1;

@end
