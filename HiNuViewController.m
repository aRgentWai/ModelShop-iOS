//
//  HiNuViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 14/6/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "HiNuViewController.h"

@interface HiNuViewController ()
{
    int picNum;
}

@end

@implementation HiNuViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view,typically from a nib.
    NSString *myString=@"MG-FAHiNu-front.png";//reminder: Setting for ImageView, View -> Mode -> Aspect Fit
    _HiNu.image=[UIImage imageNamed:myString];
    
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
        NSString *myString=@"MG-FAHiNu-front.png";
        _HiNu.image=[UIImage imageNamed:myString];
    }
    else if (picNum==2)
    {
        picNum=3;
        NSString *myString=@"MG-FAHiNu-back.png";
        _HiNu.image=[UIImage imageNamed:myString];
    }
    else if (picNum==3)
    {
        picNum=4;
        NSString *myString=@"MG-FAHiNu-01.png";
        _HiNu.image=[UIImage imageNamed:myString];
    }
    else if (picNum==4)
    {
        picNum=5;
        NSString *myString=@"MG-FAHiNu-02.png";
        _HiNu.image=[UIImage imageNamed:myString];
    }
    
    else
    {
        picNum=1;
        NSString *myString=@"MG-FAHiNu-front.png";
        _HiNu.image=[UIImage imageNamed:myString];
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
