//
//  HYAKU-SHIKIViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 5/7/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "HYAKU-SHIKIViewController.h"

@interface HYAKU_SHIKIViewController ()
{
    int picNum;
}

@end

@implementation HYAKU_SHIKIViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view,typically from a nib.
    NSString *myString=@"MG-HYAKU-SHIKI-front.png";//reminder: Setting for ImageView, View -> Mode -> Aspect Fit
    _HYAKU.image=[UIImage imageNamed:myString];
    
}

- (void) touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    if (picNum==1)
    {
        picNum=2;
        NSString *myString=@"MG-HYAKU-SHIKI-front.png";
        _HYAKU.image=[UIImage imageNamed:myString];
    }
    else if (picNum==2)
    {
        picNum=3;
        NSString *myString=@"MG-HYAKU-SHIKI-back.png";
        _HYAKU.image=[UIImage imageNamed:myString];
    }

    else
    {
        picNum=1;
        NSString *myString=@"MG-HYAKU-SHIKI-front.png";
        _HYAKU.image=[UIImage imageNamed:myString];
    }
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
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
