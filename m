Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.181.215.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777189;
	b=U77vq6LZHv921SBztkf2AthT6ucT9EFWQWiXqvrRpzLMy7JvJcXBwhfaEj58ghF+A9SE
	 MvOjYWjUBibYZYnK2IpTTMIyY5TKUxCAE+MG4WWjRyxyfnYz2VH9ereYPTf5vGFugpRaA
	 lDFlFbPUybRnij3gha+1e2foy01jHgYiMU34lko1l9stB5X4Qjj13t2Qsfy+IRBrytUtT
	 iNa19ITvYMibBjcej5uJ/FGN34yD3fWWTsrLgSbukr9XW6DnEEVtaS95ek/fgg1brzDHR
	 JtD6UMrCQD/UcrMMCaxBZFpNGAguGLk8HhpJaa+7IjVZtkOgEhK99gmx4FdfeT6VNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777189;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 X-My-GPG-KeyId:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=c622jKk5xe6foQjrBtpys9aQmyf10Pi3nMJB969BlEk=;
	b=vGBsM+XUfuGn8WNxc+huyFH18PrSbhbk1bP9lIcI7qvTekwZjPgfJLvjq4RAILCjkmzU
	 aY2F27JAgARMqpUutmfH7DznZLRS1CcN9f2G2hYIwzoKqAFCkrYEJ2ymzsxbRlpSIHQd+
	 /Xv+K3C4to7iAiZ90NSOeNSbPcpzTLAah9mUxby0yw95f9ZIt2KABhFVvGaAGnRy0mZME
	 dW8ygQfJcYFsyrjokwWLz2t06d2W/9sSMfgFhztNyQcTGFualQ12l/cvNmcv3oQZbc/RK
	 EvdWcngr6+G0ky8ok3VDOCNES/KWlQfuWpsF1SM03c6AXtNOV9dU2Kr3lzCZaBj16pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xff.cz;
	spf=pass smtp.mailfrom=xff.cz;
	dkim=pass header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=vt75y8pm;
	arc=none smtp.remote-ip=195.181.215.36
Received: from vps.xff.cz (vps.xff.cz [195.181.215.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D87A606A31A;
	Sun, 20 Dec 2026 14:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D87A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xff.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xff.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=vt75y8pm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xff.cz; s=mail;
	t=1797777180; bh=U825ipAzTO8fCNcFWlC8H6gI2LTny+wOlv+o5zwAEPI=;
	h=Date:From:To:Cc:Subject:X-My-GPG-KeyId:References:From;
	b=vt75y8pmx8FyhV1KOU8kvh6Yrp4JarGGp5AYbU+fxbvX+9SL3Gl5fs45Wm5M9JD/u
	 uyp6YkqJ6WiIdu1hKRvJrUzwke1gikSoSnwSiJbh4NHIb4Wp2BsZQmRiVGNfXdMBY8
	 26noFHReiUwA2e478iSrnIVeHJzfW5KrK1+GHu84=
Date: Sun, 20 Dec 2026 15:32:59 +0100
From: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>
To: muzafferkadir@mainlining.org
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, phone-devel@vger.kernel.org, 
	Rudraksha Gupta <guptarud@gmail.com>
Subject: Re: [PATCH v3 2/2] media: i2c: imx258: Add reset-gpio support
Message-ID: <fvtqq2rn7wj3xwftlfutxnmc2gjf7oepshhoolxbxpa6yrmuj3@yzz4pp3w6cev>
X-My-GPG-KeyId: EBFBDDE11FB918D44D1F56C1F9F0A873BE9777ED
 <https://xff.cz/key.txt>
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
 <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>

Hello,

On Sat, Dec 19, 2026 at 07:52:35PM +0300, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> reset-gpio is already documented in dt-bindings but not implemented
> in the driver.
> 
> Tested-by: Rudraksha Gupta <guptarud@gmail.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
>  drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
> index 81b1e14320e7..aeeba41c35e6 100644
> --- a/drivers/media/i2c/imx258.c
> +++ b/drivers/media/i2c/imx258.c
> @@ -9,6 +9,7 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/unaligned.h>
> +#include <linux/gpio/consumer.h>
>  
>  #include <media/v4l2-cci.h>
>  #include <media/v4l2-ctrls.h>
> @@ -681,6 +682,7 @@ struct imx258 {
>  
>  	struct clk *clk;
>  	struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
> +	struct gpio_desc *reset_gpio;
>  };
>  
>  static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
> @@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
>  	ret = clk_prepare_enable(imx258->clk);
>  	if (ret) {
>  		dev_err(dev, "failed to enable clock\n");
> -		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> +		goto err_disable_regulators;
> +	}
> +
> +	ret = gpiod_set_value_cansleep(imx258->reset_gpio, 0);
> +	if (ret) {
> +		dev_err(dev, "failed to deassert reset\n");
> +		goto err_disable_clk;
>  	}
>  	fsleep(400);
>  
> +	return ret;
> +
> +err_disable_clk:
> +	clk_disable_unprepare(imx258->clk);
> +err_disable_regulators:
> +	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> +
>  	return ret;
>  }
>  
> @@ -1141,6 +1156,7 @@ static int imx258_power_off(struct device *dev)
>  	struct v4l2_subdev *sd = dev_get_drvdata(dev);
>  	struct imx258 *imx258 = to_imx258(sd);
>  
> +	gpiod_set_value_cansleep(imx258->reset_gpio, 1);
>  	clk_disable_unprepare(imx258->clk);

According to diagram in "6.2. Power down sequence" the clock should perhaps stop
first:

  https://xff.cz/dl/tmp/d5d548ce86a57104.png

Regards,
	o.

>  	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
>  
> @@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *client)
>  		return ret;
>  	}
>  
> +	imx258->reset_gpio = devm_gpiod_get_optional(imx258->dev, "reset",
> +						     GPIOD_OUT_HIGH);
> +	if (IS_ERR(imx258->reset_gpio))
> +		return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_gpio),
> +				     "Failed to get reset-gpios\n");
> +
>  	ret = imx258_get_regulators(imx258);
>  	if (ret)
>  		return dev_err_probe(imx258->dev, ret,
> 
> -- 
> 2.56.1
> 
> 
