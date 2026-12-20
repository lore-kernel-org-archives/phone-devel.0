Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781731;
	b=L2NVjSODNa21t6B6n9OEL8XCwjp8hYDJPj9Cadvg5l23qHD/lzGHsMmv2Jq1ODoIiGj3
	 CkyWRZSnbRqQUUia93pUYDr6XhQmYiweP/HkWZsP0wa5K3VJAYhxcpeptLfoQaqoicruW
	 6bBrldsX7TauI+p3M5iV51uhUdyS6scnbsqbZfEjvvAUpRclDjd81zRYDln0yywoIU15f
	 9GxxbuACsr6XQZNHYZ2KmUMBU/CV9GS1M7ThBh8d2Yf5HCkDGoWkSvI2X1vUZCPTkssrt
	 POD1PxJCGH5Ia4oHM49B6ZNKLVM0itzf96ezOQv8hFKNTHGgwyjFR0J/F/F6TXkt+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781731;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6FpXJl/LP3iMmFVIdX+IUcb9B+45yrqEWWU0oJ23lVg=;
	b=VSxILvbndi53+HWfuxhCC2Tln6iBmujq/NKLUNKLe6YWqukbi9dMjpNt7N6uLXFsyYM+
	 Z/LyrlhZOd77+cqguVqsGy21u3CkJJEex6xql/yOGz6F5Gxyr3DTC2TGV/oRsdS6E60r2
	 fjuK7zBGjPQymOvrnsAGgv4ax40JRqvlnrXMfsc+hTisVyWg0R+t9Ty68UiAhs+vsfPtk
	 ZH0l1vfBkSLgfaqJfOVvofn1iStPQ8ingkWssxan4K3Za7UpUP/PsIwY+D9iGfGqMGl68
	 h8Um93i1O11nys/y9oHFNc9E7fD7+GHNagAEcxi9zQ3lwgV81UJEmdWAN8OEseuvKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="qj/jXViG";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=sIbL7atH;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B25B606A31A;
	Sun, 20 Dec 2026 15:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B25B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=qj/jXViG;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=sIbL7atH
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797781691; bh=6FpXJl/LP3iMmFVIdX+IUcb
	9B+45yrqEWWU0oJ23lVg=; b=qj/jXViGce/31Ki8BpSa9F/f9bUS3nCr2gW/fzDGDoknEaYfzL
	k4ruMf6DlLeu1NP7O/sa1HZwT4JicT+4wICw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797781691; bh=6FpXJl/LP3iMmFVIdX+IUcb
	9B+45yrqEWWU0oJ23lVg=; b=sIbL7atH7Gwk3W4YJlDRLU3E59TpsCxYEDX8RwJJrKx/rdL04Z
	KcPtvQEwzpc+ZUw4mhnVe5NhXNu/glqpjVPpDIb7+k40fRg0dXnFaWzADSW6Od8x5UIqGpbnyXf
	Sjl5/VMnss5jESur0YyLauQr2p7s0xvyZX72kZjVSdVpr3fhGyWhooNfoW2SoIyvq4qQjNhDTVm
	um6cYbRNMEhGwRaJDcx8M+ThpLewCLqwthY2jAETq2k8lKzAT3qo3mzrHT4XKksvI8wmsaHchPV
	bVaurLa/K68hJNWQ+KQOdJ5a+3qjx8aeV803p3ZEP9pM6lzPb8ueFskwIPGC0suQFXA==;
Message-Instance: m=1; h=sha256:WbMtGNah+EHsM7mQAbHjeMOse979gfwBwyvVatZo
	eQQ=:CWjimaNaKAl2RJ567Lpwd1Rdk1AYhnK8Az5DQf73tTM=;
DKIM2-Signature: i=1; m=1; t=1797781691; d=mainlining.org; mf=PG11emFmZmVy
	a2FkaXJAbWFpbmxpbmluZy5vcmc+; rt=PGd1cHRhcnVkQGdtYWlsLmNvbT4=,PG1jaGVoYWJA
	a2VybmVsLm9yZz4=,PHNha2FyaS5haWx1c0BsaW51eC5pbnRlbC5jb20+,PGxpbnV4LW1lZGlh
	QHZnZXIua2VybmVsLm9yZz4=,PHBob25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=,PG1lZ2lA
	eGZmLmN6Pg==; s=v2-ed25519-20261206:ed25519-sha256:SbHWZkoo8F4LxATlY+p0GUgH
	thqoCFggruvvtxYlLW+BP86IxXQZwlygU6TtXRsB9Kg0pZcv8U0qwWpH+ihVDg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA8cLEA=|v2-rsa-20261206:rsa-sha256:MNJHl64jLZ0NDDWeO7es8khWByt9
	JRwOZGvEOlGBk7GywakzO8HPIJfT38tUNcvTC//XV/MWFbh7J665dI+nMyu6p4517Y6TgPXB
	VlyPIBUtqYQLco7Xvr/syA5UuJ+w2IuRiocQ8JCBc5UCKoYeSi79qdMblj2CRRV0Biq3N9tw
	AZQdZCdGi8HJostzrdvl8I2PoB9PugrpDPubc3FooO/b5ovt+iY081OtwNC58sLgENnkeOUH
	j2Ewwg7WwF1ZarK+gWe9qZwgTlrQRP77tzFrcfVsoRx99BDGUKNp3Z/ns2PC1LVuhPiYmI2Z
	plNMeaOwYBRL8FMR5a0HUElY0w==;
Message-ID: <b55961ed-6f45-4ebe-b2eb-90b704f231e5@mainlining.org>
Date: Sun, 20 Dec 2026 18:48:10 +0300
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] media: i2c: imx258: Add reset-gpio support
To: =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 phone-devel@vger.kernel.org, Rudraksha Gupta <guptarud@gmail.com>
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
 <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>
 <fvtqq2rn7wj3xwftlfutxnmc2gjf7oepshhoolxbxpa6yrmuj3@yzz4pp3w6cev>
From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Content-Language: en-US
In-Reply-To: <fvtqq2rn7wj3xwftlfutxnmc2gjf7oepshhoolxbxpa6yrmuj3@yzz4pp3w6cev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for review.

On Sun, 20 Dec 2026 15:32:59 +0100, Ondřej Jirman wrote:
> Hello,
> 
> On Sat, Dec 19, 2026 at 07:52:35PM +0300, Muzaffer Kadir via B4 Relay wrote:
>> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
>>
>> reset-gpio is already documented in dt-bindings but not implemented
>> in the driver.
>>
>> Tested-by: Rudraksha Gupta <guptarud@gmail.com>
>> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
>> ---
>>  drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
>>  1 file changed, 23 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
>> index 81b1e14320e7..aeeba41c35e6 100644
>> --- a/drivers/media/i2c/imx258.c
>> +++ b/drivers/media/i2c/imx258.c
>> @@ -9,6 +9,7 @@
>>  #include <linux/pm_runtime.h>
>>  #include <linux/regulator/consumer.h>
>>  #include <linux/unaligned.h>
>> +#include <linux/gpio/consumer.h>
>>  
>>  #include <media/v4l2-cci.h>
>>  #include <media/v4l2-ctrls.h>
>> @@ -681,6 +682,7 @@ struct imx258 {
>>  
>>  	struct clk *clk;
>>  	struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
>> +	struct gpio_desc *reset_gpio;
>>  };
>>  
>>  static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
>> @@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
>>  	ret = clk_prepare_enable(imx258->clk);
>>  	if (ret) {
>>  		dev_err(dev, "failed to enable clock\n");
>> -		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
>> +		goto err_disable_regulators;
>> +	}
>> +
>> +	ret = gpiod_set_value_cansleep(imx258->reset_gpio, 0);
>> +	if (ret) {
>> +		dev_err(dev, "failed to deassert reset\n");
>> +		goto err_disable_clk;
>>  	}
>>  	fsleep(400);
>>  
>> +	return ret;
>> +
>> +err_disable_clk:
>> +	clk_disable_unprepare(imx258->clk);
>> +err_disable_regulators:
>> +	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
>> +
>>  	return ret;
>>  }
>>  
>> @@ -1141,6 +1156,7 @@ static int imx258_power_off(struct device *dev)
>>  	struct v4l2_subdev *sd = dev_get_drvdata(dev);
>>  	struct imx258 *imx258 = to_imx258(sd);
>>  
>> +	gpiod_set_value_cansleep(imx258->reset_gpio, 1);
>>  	clk_disable_unprepare(imx258->clk);
> 
> According to diagram in "6.2. Power down sequence" the clock should perhaps stop
> first:
> 
>   https://xff.cz/dl/tmp/d5d548ce86a57104.png

I will fix the order by sending v4.

If I am correctly understanding this, there should be a wait before
disabling regulators.
Could you share T1 time too? Or is it not needed?

Best regards,
Muzaffer Kadir

> 
> Regards,
> 	o.
> 
>>  	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
>>  
>> @@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *client)
>>  		return ret;
>>  	}
>>  
>> +	imx258->reset_gpio = devm_gpiod_get_optional(imx258->dev, "reset",
>> +						     GPIOD_OUT_HIGH);
>> +	if (IS_ERR(imx258->reset_gpio))
>> +		return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_gpio),
>> +				     "Failed to get reset-gpios\n");
>> +
>>  	ret = imx258_get_regulators(imx258);
>>  	if (ret)
>>  		return dev_err_probe(imx258->dev, ret,
>>
>> -- 
>> 2.56.1
>>
>>

