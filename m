Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854059;
	b=CLBx90bByFHUnjIlF5BqRBnkDd1+UdAl1sPuosnKKk8MjiLmsRKRDE/+s6X+u0VR++UK
	 B57i6e55ATLtdAtFTmi/q4eygpCkuHuiomY17XT4Bw2MQbEiz2WHw++PVnT1y/mWxVHT1
	 MP93VvAoV3EdG85nAVhY4IJFtgG6Ls6kF2cw6kP3QRaghifOLN9se7Vy0EQl1JomnG/MR
	 rK4aA7d/NooGvmYpR7/xWjFOH3Yw1m1osjg9B4e2tC8uCWoMeww6aJH+iA2lkJt5HSIp8
	 cWothFyhViG8EFIeUXfxuyH8dcf7dcqqDVi/1QfibrnVi+o0JBxgohxkeHGdyCkmcZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
	b=4DCI6A2hmPv13VBe+CetRFxvUwT4kMOJEqRhte95kPRxrNPMSUkEk0gcJLpCd3JEb3Qk
	 k7fTQWg1ucxM7E+XoI8nmlSU5EYj9VnbFFfheeaK4+VBb8GebwXvk9bm6LjzGikvuo9C8
	 zDgIMKIc6xiP9AHYgaOOfvEc2ZWrNJqqNRD1c8MdrjYjM2wcKixWM+ucGmD/7TtM8B8SM
	 0AqKWnVsbbrQoptS7eRL1GLtVSqpzt6qNl+ZWhQTnQ1m7Xx2qVzLgAgCnUnrpOjdazmvj
	 ZctM5S+4pnR/ZvQSse/VfKK/MZlywgeCvJ2aAf5iG0EPf4WDjcXfCfWlRoIgvB66+xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=gR2edybm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E219606A31A
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 11:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=gR2edybm
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-582f369f7fcso2046579b6e.2
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 03:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854057; cv=none;
        d=google.com; s=arc-20260327;
        b=E3XJXv/egGOa4iGyEni91mWURQip6ghLYi81sSqHQJ3uBJyrQN9+XBfit1VbL7cbg8
         nC1Ab/VqkYDr5FhoMHKE2EAJawZ7KmDz/R0PsExTlNA6ySAUlnvJ8bDOkwiZnGiIBtYE
         YaxHTlSYLac4SSJ9vpAeDePzGDs1mgEMYD/G5uhmmGYaoJiXVjqihhalUxJzWZVhn52U
         JUaxIHXZANSIqzulsQBvGntv0LliqzUIW1MLCB70GHoO9egklbjGBI2iptDmezJvKHqN
         jZCEvWBNrCWFwt5Cz8IqNF+FsDVSEKK+43jmY9ct3oLvm0/JFh01yRCKDcviyxzHf2x4
         ur+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        fh=1wybSYjhjPbjgM2ZSxBaATDdUv0aBkdSj9iaJg/L6HM=;
        b=lL9P4wCGsTZCceT1a1ecfKDShbiJeza7LtgNxZRe7B0irJ9uOsl6vVZUpCjwNfUDiy
         yfIXDa+jV+t/nr//rAdG6DdSogjJGtJEGewoRNP98TFe0mmsaMhXq68L/9IoaiYwzr91
         lBvDelrJ1AYholZYUID8R7TwGUJoY0Ze1L3+s/u16nWDsDQoQxKno1lb5tMr6JJjLO4t
         Dh1JOGTzOX6wzgQ4MRyj7ZfwBSJauXqIAxKJ+YT44jgDPhpTuqXRKmFS6s/gEEjYxUoF
         cR+w6ouf6/UufZYlN6mpUuSvyHpDoaEobaD1XEg0cvrjQSxVQmTkVMVytvfyEiVnSGdA
         5AVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797854057; x=1798458857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        b=gR2edybmY5i6cZVOzq4sq6eQjL7g58nc8GdI08H1GMapT4zW6m1KNfffV7DIEq1uJn
         sw0XHMXMDX2JReE4GulZ8ck8WVXVX+Ivfo9raxFGMKKXeFYbXy0B8Jq2t0VJbAS+iI1B
         QkbUYLZeRad92JyL95WTZIIhxLexnbEey5rCz4wXI92sAdZ9Z6tJHJftREfmlsMDZWgm
         JLhKJQYxCH5Nubp/vHDUiHOElb4wiDVK9DKmeeN51jsJMIWnLJuwujhfNDt0pU2G46um
         /4RtoIPnzt/0sM5KBRLS8Q6PseuCYqOptMthua3xpEleWX9EKdFckV/8dlzkCAP8gALT
         HePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854057; x=1798458857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        b=r1HFxIoDAXzXC7GhLf7VUQDxB5Xy+f5etzFyd8H9RWoRKbapHykiiUA6IH2TyI2HfK
         5gDdVoXyIkIJUtQNP2ev7P56+pRmMGnuAQpP/riceof7DXJoqYBYMIA2v8Q2pHTjRTlN
         S3RWS3ZpDd5AwuOwPmPtPFFeu4K4V3LS+bFjahvGmLq0W4BRb+11KCd4894WFGyArFAL
         0a03Z18YG+XpyV3kHE2s6mJHvL/1xsAyFgc6rmY2LK1+YjIJW/oxU0z1A5u4vckY+5Qi
         cwD4F6s681JtpT6LVHZsLOUOhbCTjuXfth4ss4jmBFDejH7udosSHE+Pd2gA0OEcJfhJ
         zLNQ==
X-Forwarded-Encrypted: i=1; AL+hErGQoWANCAJ9MKxFvlt+BieJLolCXP7LzqDdoer0GL2YBUPjJocv8bxaiP9dbBDxBxWqXSPKoQDoBNmp6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSngVqUeqcG+Qs0W80vn69pYFWgePi4vSMJtxfso2w1nAk8ZQp
	TeMhm5H8glp7mhViSTRmmz26VS2GJciLYMyHyvP7Rym/LWZ+vkKxV6nocZBWYeta8GZ3HuBqE7l
	2sWfzoo4gE9ufuj1i+dwN51yWA/yewypuky8Yrk7QP3Bg9y7/7T9PSb0=
X-Gm-Gg: AZFdTZfqXbQh81nBf1y8HJv6OMMJmKg5YXiZkTkYhHwUYs3kksPSXxrol/H97Ob3pIY
	4lXw+Tcr20Yf2chdOkHXo7ka2z4lVX885GtJKWZaFUIreQSAg7cD86I0Wv6XUW7BM9pw/PJVYwc
	TcX5y1YAygav6j9E0gZsKJZw7FqcJDOW9CIx3ODbqS0l5uho+rcbnKGmbG624dPLOz3uag6v5r8
	YjG6MSQNj/o+wmXSm2N8pNc0WYpqdZdhabuisdJJYw0vrmzuGl9fqnmjWNEjQlUKwyc8gAYG19m
	D5cXKsjPYaFPDUZSwbJS0QCyzObxAbywXkG1Y5a8jr3z+5Y6fO3f7iDdHrSZMeH/bJHQcBZz0R/
	f6P1yVt84BW4v2oWQrDtF+pTTyYxUelHlJey4Wg6Y6cKUbikahKXMnkuyY6aPb4wODTYs38Hsku
	HO7KYobX1XoPHv7CCSn7vmyq4v0mwhv0m2I2nka8XjC4/gdx9R2ofDAblflM2uN4ATMVhSMhglT
	t4=
X-Received: by 2002:a05:6808:130a:b0:582:4f94:d9ce with SMTP id
 5614622812f47-585429fae7amr6280899b6e.35.1797854057440; Mon, 21 Dec 2026
 03:54:17 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
 <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>
 <fvtqq2rn7wj3xwftlfutxnmc2gjf7oepshhoolxbxpa6yrmuj3@yzz4pp3w6cev> <b55961ed-6f45-4ebe-b2eb-90b704f231e5@mainlining.org>
In-Reply-To: <b55961ed-6f45-4ebe-b2eb-90b704f231e5@mainlining.org>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 21 Dec 2026 11:54:00 +0000
X-Gm-Features: Aa3M54oxEHyqZhpFn5X1HFnXizrzdALXeNI-jL9pL7yQHhXyhBwNjaMxAxUBMkk
Message-ID: <CAPY8ntBi4QshGfigjtTf1B4tMyWKbrvprk3xtXJU5A9xES8vOg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] media: i2c: imx258: Add reset-gpio support
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, phone-devel@vger.kernel.org, 
	Rudraksha Gupta <guptarud@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muzaffer

On Sun, 20 Dec 2026 at 15:48, Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi,
>
> Thanks for review.
>
> On Sun, 20 Dec 2026 15:32:59 +0100, Ond=C5=99ej Jirman wrote:
> > Hello,
> >
> > On Sat, Dec 19, 2026 at 07:52:35PM +0300, Muzaffer Kadir via B4 Relay w=
rote:
> >> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> >>
> >> reset-gpio is already documented in dt-bindings but not implemented
> >> in the driver.
> >>
> >> Tested-by: Rudraksha Gupta <guptarud@gmail.com>
> >> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> >> ---
> >>  drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
> >>  1 file changed, 23 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
> >> index 81b1e14320e7..aeeba41c35e6 100644
> >> --- a/drivers/media/i2c/imx258.c
> >> +++ b/drivers/media/i2c/imx258.c
> >> @@ -9,6 +9,7 @@
> >>  #include <linux/pm_runtime.h>
> >>  #include <linux/regulator/consumer.h>
> >>  #include <linux/unaligned.h>
> >> +#include <linux/gpio/consumer.h>
> >>
> >>  #include <media/v4l2-cci.h>
> >>  #include <media/v4l2-ctrls.h>
> >> @@ -681,6 +682,7 @@ struct imx258 {
> >>
> >>      struct clk *clk;
> >>      struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
> >> +    struct gpio_desc *reset_gpio;
> >>  };
> >>
> >>  static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
> >> @@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
> >>      ret =3D clk_prepare_enable(imx258->clk);
> >>      if (ret) {
> >>              dev_err(dev, "failed to enable clock\n");
> >> -            regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->suppl=
ies);
> >> +            goto err_disable_regulators;
> >> +    }
> >> +
> >> +    ret =3D gpiod_set_value_cansleep(imx258->reset_gpio, 0);
> >> +    if (ret) {
> >> +            dev_err(dev, "failed to deassert reset\n");
> >> +            goto err_disable_clk;
> >>      }
> >>      fsleep(400);
> >>
> >> +    return ret;
> >> +
> >> +err_disable_clk:
> >> +    clk_disable_unprepare(imx258->clk);
> >> +err_disable_regulators:
> >> +    regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> >> +
> >>      return ret;
> >>  }
> >>
> >> @@ -1141,6 +1156,7 @@ static int imx258_power_off(struct device *dev)
> >>      struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
> >>      struct imx258 *imx258 =3D to_imx258(sd);
> >>
> >> +    gpiod_set_value_cansleep(imx258->reset_gpio, 1);
> >>      clk_disable_unprepare(imx258->clk);
> >
> > According to diagram in "6.2. Power down sequence" the clock should per=
haps stop
> > first:
> >
> >   https://xff.cz/dl/tmp/d5d548ce86a57104.png
>
> I will fix the order by sending v4.
>
> If I am correctly understanding this, there should be a wait before
> disabling regulators.
> Could you share T1 time too? Or is it not needed?

According to my datasheet (V1.0.3 2018/02/19)
T1  XCLR Neg-edge - VANA (VDIG or VIF) fall  - 0 =CE=BCs

So not needed.

  Dave

> Best regards,
> Muzaffer Kadir
>
> >
> > Regards,
> >       o.
> >
> >>      regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> >>
> >> @@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *clie=
nt)
> >>              return ret;
> >>      }
> >>
> >> +    imx258->reset_gpio =3D devm_gpiod_get_optional(imx258->dev, "rese=
t",
> >> +                                                 GPIOD_OUT_HIGH);
> >> +    if (IS_ERR(imx258->reset_gpio))
> >> +            return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_g=
pio),
> >> +                                 "Failed to get reset-gpios\n");
> >> +
> >>      ret =3D imx258_get_regulators(imx258);
> >>      if (ret)
> >>              return dev_err_probe(imx258->dev, ret,
> >>
> >> --
> >> 2.56.1
> >>
> >>
>
>
