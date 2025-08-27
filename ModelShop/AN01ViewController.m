//
//  AN01ViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 10/6/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "AN01ViewController.h"
#import "AppDelegate.h"

@interface AN01ViewController ()
{
    int picNum;
}

@end

@implementation AN01ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view,typically from a nib.
    NSString *myString=@"HG-AN01-front.png";//reminder: Setting for ImageView, View -> Mode -> Aspect Fit
    _GundamAN01.image=[UIImage imageNamed:myString];

}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
- (void) touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    if (picNum==1)
    {
        picNum=2;
        NSString *myString=@"HG-AN01-back.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
    }
    else if (picNum==2)
    {
        picNum=3;
        NSString *myString=@"HG-AN01-1.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
    }
    else if (picNum==3)
    {
        picNum=4;
        NSString *myString=@"HG-AN01-2.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
    }
    else if (picNum==4)
    {
        picNum=5;
        NSString *myString=@"HG-AN01-3.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
    }
    else if (picNum==5)
    {
        picNum=6;
        NSString *myString=@"HG-AN01-4.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
    }
    
    
    else
    {
        picNum=1;
        NSString *myString=@"HG-AN01-front.png";
        _GundamAN01.image=[UIImage imageNamed:myString];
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
