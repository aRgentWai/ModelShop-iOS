//
//  HomePageController.h
//  ModelShop
//
//  Created by Alex Yiu on 10/6/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface HomePageController : UIViewController{
@public;
    UITextField *mPassWord;
    UITextField *mUsername;
}

@property (strong, nonatomic) IBOutlet UIButton *mlogin;

@property (strong, nonatomic) IBOutlet UIScrollView *mUIScrollVIEW1;

@property (weak, nonatomic) IBOutlet UIScrollView *mUIScrollView2;



@end

