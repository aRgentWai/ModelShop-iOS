//
//  SpidermanViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 5/7/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "SpidermanViewController.h"

@interface SpidermanViewController (){
     int picNum;
}

@end

@implementation SpidermanViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view,typically from a nib.
    NSString *myString=@"spiderman-front";//reminder: Setting for ImageView, View -> Mode -> Aspect Fit
    _Spiderman.image=[UIImage imageNamed:myString];
    
}


- (void) touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    if (picNum==1)
    {
        picNum=2;
        NSString *myString=@"spiderman-back.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    else if (picNum==2)
    {
        picNum=3;
        NSString *myString=@"spiderman-01.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    else if (picNum==3)
    {
        picNum=4;
        NSString *myString=@"spiderman-02.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    else if (picNum==4)
    {
        picNum=5;
        NSString *myString=@"spiderman-03.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    else if (picNum==5)
    {
        picNum=6;
        NSString *myString=@"spiderman-04.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    else if (picNum==6)
    {
        picNum=7;
        NSString *myString=@"spiderman-05.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
    
    else
    {
        picNum=1;
        NSString *myString=@"spiderman-front.png";
        _Spiderman.image=[UIImage imageNamed:myString];
    }
}


/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
