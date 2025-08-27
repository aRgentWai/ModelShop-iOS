//
//  BYARLANT-ISOLDEViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 5/7/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "BYARLANT-ISOLDEViewController.h"

@interface BYARLANT_ISOLDEViewController ()
{
    int picNum;
}

@end

@implementation BYARLANT_ISOLDEViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view,typically from a nib.
    NSString *myString=@"BYARLANT-ISOLDE-front.png";//reminder: Setting for ImageView, View -> Mode -> Aspect Fit
    _ISOLDE.image=[UIImage imageNamed:myString];
    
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
        NSString *myString=@"BYARLANT-ISOLDE-back.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
    }
    else if (picNum==2)
    {
        picNum=3;
        NSString *myString=@"BYARLANT-ISOLDE-01.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
    }
    else if (picNum==3)
    {
        picNum=4;
        NSString *myString=@"BYARLANT-ISOLDE-02.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
    }
    else if (picNum==4)
    {
        picNum=5;
        NSString *myString=@"BYARLANT-ISOLDE-03.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
    }
    else if (picNum==5)
    {
        picNum=6;
        NSString *myString=@"BYARLANTandGundamAN01.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
    }
    
    
    else
    {
        picNum=1;
        NSString *myString=@"BYARLANT-ISOLDE-front.png";
        _ISOLDE.image=[UIImage imageNamed:myString];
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
