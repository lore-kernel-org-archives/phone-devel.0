Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049777;
	b=YBoq/PG+v/nvTGKakaDC/yUnnedhzDY7va9OaYD9447Ubl6WhNR0gImQzJRJFAqcUKoJ
	 IOnNODJzgzPJ2SRfQjeeqkO+bOQ5iTiZThYKvNLyMxCjnT+nzaLyeLGxRltsxuHnB19DF
	 msCfYHpxySDmOwDllFXQFO7uXTD14qvPCG8onYcG1+8DD7aG6hyy/X1GQvx3IAlMGLYFh
	 67yPCY6o02TD1wqvKzlyXYpxvpEvw8yJMH7AV9tw8ptl9QDgzj3cVYWUGEXDzJlfF1z21
	 rjZcOfLInXBdAqZ13DNY29jPRwvYnNk9zhHuQj4pNws/gAATG2nsLHAJbo6uojkn0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
	b=DoAod7ypt4JLHJ4GA96hIOQWsiijwAk8EO7EHNwALI99svSI3wc//eLgMlsatWZbOH0u
	 iOHwCT8OiKr7XPnLbkzb5E8B3JKy83gHmojaSnrTjrIsJHaIInpIkaslaQqevZioF6AVQ
	 vzuQx2LLsD5N6MFb26J26ixpzhA0cZRNx3uiGvZeiggI7WQCVy0wIcBx4NANArchCtrQr
	 pjlDoF0/CyMsFgaiWNDZeFEP/zPx7ZjYHzwQ0AH0vB1gxt1yJaDTT+QDf5t7thUdBq13r
	 BXFAXfxbKjCfpd8bS/6dMOSvLtUcErUAuX8wNurnHyO4uORUekAfKKprSTVfRGf9ZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ke1x5DPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=US35DEUx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F44606A31C
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F44606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ke1x5DPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=US35DEUx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8INY2348525
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 14:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=; b=ke1x5DPw/IaFUkW1
	AHxSAqxmARcaBUPWXTb7RFT0YmN1C8KLZfvsEOyYj3O51Amr7PZyyyPuh91Teu5y
	R8mtlc3AVLBG8eMa84LYNG1or1nk1s07VTrYX4hjCWNNGvvGuCOgE0aeKRwTgnva
	gFQnXduoLdZ64xauJI5RDBjJFsen5HFHBLTn9hN4ONZdogtMi0qzYvntRNgfe96J
	Ny0BcpytTPrkeA6hTyr1pbPGA+OF805I1f1vyx4okZS6QppXZSaq2/jK1NV5G373
	ddrt/nAFxD73WxXBVph+lbX6kFCIjdq6+HHGPiiUcdi9gHibIs7Tys6DisGBJVDh
	HD05Ig==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793h23h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 14:42:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ead18311ebso2668469e0c.3
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796049775; x=1796654575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
        b=US35DEUxpubC1vnEPNmNOpSwcRrJuGENEgjM5nng3EmtCPPiB0nRgLKRDIe9D0cRVN
         SbZXrL6NbVYRfVm6juSd+pi7U5gIybpljnkqvmzsEOSuHM023WTt3JOD/4y+QA6ulgvV
         /pQz4NHJUGQEKvhPCB/Q6bKAqwN08QxMgBuMT7Oj0mwUOXVsmk9r/A2xnI+a+xwL6O4x
         zLUYOVk6+ImFrkoKHHFw260LuoKgqPTFAhyByPTpLyJF5iCaXdq2nj6EwYx82YPcFvAG
         CkNbbPJlOJUpGZCHr9mF/LoCyaOq3imts9cDTrAVeGk68/IJCu6taudkToLWm4NGwJbV
         jpPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049775; x=1796654575;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
        b=pKjnl6m3gNgXSoTeXxzjEWdWHpgL3KHG1BDTGEKqWc7KNcPemvZnTbo/j7CTG13Kb0
         1BKOtzvYb52AxX0d33fRW9i3DYJwAFBn/Zw2qLreWP3dGE9rZIa1Na9gEqlVsbLK05vb
         QmCMTuRgyNl4JgB6ouha5lHF6WCL+ftSJCBIRXhWWpzUFWFVUB/lqIh5fi+NVRtuwBwN
         INuRniCuv3C8hpThGEMQoXMJYO8S5M4+X/Hq4Fib00BViu2Ln38s2F/PHrOriUjMZ8aU
         VVa5IG9XIeQvD4dWF90NoND7RXEAFoIyvFZLd5GRuwc4ZSs1C0SVDazJ2kzgjsQI5lT3
         VVYA==
X-Forwarded-Encrypted: i=1; AL+hErHGK7L+0ceyoRgSBl4pjzOCINWgHYeAt0kQKbhjgoQ0jvDH3OCYaK3B6EbskzvaqSBXpBg/cB7zOCbuew==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rzzm8jI82CxbmxSO9AxVr/QqRZkBEJpSrnqCxMce+WJXqRmiK
	ybgKuPYGFs5IsrJ6r3/EiJ8NzFBBGNipI+j5war+t3WKOaDH72S9hivGsFmIZbQ7oApZw9WR2Co
	pyG51jenvr4lPbTNoWa3lGFMtyc3s5euDALn7DbcJr/d22n6/80YLAZCGailIj9/TzQ==
X-Gm-Gg: AZFdTZc2s1RyZ7mEoDywVnfVmlH26qEOsUvKM1Nbp4bjS2Z2fZSsYRYIgB0dtPZk0qL
	FZk1mHPqmzYIVEq1Ym2ZmJlBeQo8qGcVNiTBhqzKjdmaoFY4tsdbPCtuATmE0vMElNPbo7GaMWC
	uE8+xvT9UM1yiI2WiscANUxGYC6ED6QSZtQGvmvHKIfJ2tkNOMgrSo9YaBvSC69uxokp4zuxi35
	p9yWGZ4SFmB1482AbfySI+B1vWfJ8jSAwzIuL472jDNY7IequfxjDt4Z3safoMEKV9c92IzS6d6
	kE/bnyc95z9u7WaDNxN3GzlOHbjQwXw2ZO0r8eEx/a/415Kv2Uzp12rNDMKmMFGgytOebkOlL1j
	KTM3oLDoGI+00BTHSMXz61joxDgGnMzT5qt1Z6r8EAthUQ9FAxQ6IE+0EZ1qOBY9X7GaAdoY=
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr9766618e0c.23.1796049774889;
        Mon, 30 Nov 2026 06:42:54 -0800 (PST)
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr9766556e0c.23.1796049774096;
        Mon, 30 Nov 2026 06:42:54 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb11ff543fsm7126500a12.2.2026.11.30.06.42.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:42:52 -0800 (PST)
Message-ID: <462ca475-5b95-4804-83b9-15e7040a9997@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:42:51 +0100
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
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
To: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        kieran.bingham@ideasonboard.com
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        libcamera devel <libcamera-devel@lists.libcamera.org>
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXw3w9rtVwaaVX
 39h3VYOZ4F4/tSXWkSXlUJZ3wpkEua+B29p9GsgqpG+uuLcK5mrsEvNTHCOjsq7XzDMX/bQPqph
 /5NRDpYEVq9FVJMMvpw7RA6CLPw+IcA=
X-Proofpoint-ORIG-GUID: 26l7mnQSZ-tSpx3IteF6TLdNpKcDFZI8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXzsYzDdnzXbwl
 YFs1Yb30HWXTTwsP1qDLaLH4Z5EdNyBeWn07vc21QEov4jyHtzU+4C5bH1z5oDbiPoZchQPLsFh
 1Sx26lSMzypiVuKIpj7VNYJLJoefSyG6d2xnwKDxnY2L141BtCJE6EXOkYPm1paa5FiO3uMsW3W
 Of/q+XhBm9GKZDG8BEvtPEtfo/pqmltP5+lruepBxskp5Ip75whsF4UEUdLQw5efVtrXJYdjO2g
 c/emnep3hNgAWxlpvKVuS9O8yr7SUopzWQd8Sip28l6kSX/yWVdBpww9hrHOte7UUL5iSEomrQ6
 WvqX+od4bxRusKD9XR1oi+HYgNUni7G5ub3Jar9A4kNUmVnsFz9jHZec8XyRMm5JibjJ+KStHog
 H2vq1HGjHvYsX2kM+vL/TCbw2cu4/myPnU4MJicrXFCfmbek0ugvckoyUJ5zGKfvodIoPhXumGC
 ACk/AOmPMOmrqpnW6pw==
X-Proofpoint-GUID: 26l7mnQSZ-tSpx3IteF6TLdNpKcDFZI8
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d8b6f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=LCWlJkpBAAAA:8 a=aCi4MdHnMIqXM8Acie8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=z1lahxahPt366DkPXCx7:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Hi,

On 22-Sep-26 21:39, Cédric Bellegarde wrote:
> When a sensor's fwnode references an ancillary lens or flash device
> (e.g. via the "lens-focus" or "flash-leds" properties),
> v4l2_async_create_ancillary_links() already creates a media controller
> link between the two entities, but their runtime PM states remain
> independent.
> 
> This is a problem for devices such as VCM lens actuators, which are
> typically spring-loaded: holding a position away from the spring's
> rest point requires continuous power, and the position is not retained
> once power is cut. If such an actuator is allowed to runtime-suspend
> independently of the sensor, the lens can drift back to its rest
> position during an otherwise active capture session.

In my experience at the moment we actually mostly have the reverse problem,
on x86_64 devices a runtime-pm link is created from the VCM device
to the sensor device, because they are both powered on through the ACPI
power-on sequences from the sensor.

And VCM drivers power-on the VCM as soon as the /dev/v4l-subdev# device
for the VCM is opened, which now also powers the sensor on leading to
undesirable power-consumption especially since libcamera typically opens
all v4l-subdev# devices as soon as a libcamera context is created which
e.g. pipewire does.

I do like this patch though since I think it can solve all of the above
problems in one go.

What we are seeing on x86 at least is that camera-modules are designed
with regulators, but also e.g. power-down / reset pins shared between
sensor and VCM, assuming that the sensor + vcm are always powered on/off
together.

And sensors are already powered-on only when streaming (vs the VCM
drivers powering them on as soon as the /dev/v4l-subdev# device is open).

So what I think we should do is:

1. Add this patch to always automatically power-up the VCM when a sensor
   powers up (so when streaming for proper sensor drivers)

2. Drop the runtime_pm_get() and put() calls from the open()/close()
   v4l2_subdev_internal_ops for VCM devices so that they no longer are
   always on as soon as userspace has the /dev/v4l-subdev# VCM node open.

   This also requires no longer probing / powering up during probe() as
   this will fail when patch 3 is added into the mix.

3. Drop the runtime-pm link added by drivers/media/pci/intel/ipu-bridge.c,
   removing:

        device_link_add(&vcm_client->dev, data->sensor, DL_FLAG_PM_RUNTIME);

   which is in essence the same link from this patch in the other direction.
   Note:

   3a) This needs to be last to avoid regressions.
   3b) Maybe we should not drop this, avoiding the need for changes to
       probe() in VCM drivers. Although IMHO just delaying the VCM detect
       code till first power-on would be better.

Assuming we can all agree as the way forward to solve the power-management
issues surrounding VCM devices then a series implementing this would be very
welcome!

Regards,

Hans





> Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to request
> that its runtime PM state be linked to the associated sensor.
> 
> Signed-off-by: Cédric Bellegarde <cedric.bellegarde@adishatz.org>
> ---
> Link runtime PM of ancillary devices such as lens actuators to their associated sensor,
> while allowing actuators to autosuspend when idle.
> 
> Example usage:
> https://gitlab.com/gnumdk/linux/-/commit/82b2d71415a1d95b2170e19ce025afc8bbdcf145
> ---
>  drivers/media/v4l2-core/v4l2-async.c | 18 ++++++++++++++----
>  include/media/v4l2-subdev.h          |  7 +++++++
>  2 files changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
> index 460bf3dbbb88..22df627153b8 100644
> --- a/drivers/media/v4l2-core/v4l2-async.c
> +++ b/drivers/media/v4l2-core/v4l2-async.c
> @@ -318,6 +318,7 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  {
>  #if IS_ENABLED(CONFIG_MEDIA_CONTROLLER)
>  	struct media_link *link;
> +	struct device_link *devlink;
>  
>  	if (sd->entity.function != MEDIA_ENT_F_LENS &&
>  	    sd->entity.function != MEDIA_ENT_F_FLASH)
> @@ -331,11 +332,20 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  	}
>  
>  	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
> -
> -	return IS_ERR(link) ? PTR_ERR(link) : 0;
> -#else
> -	return 0;
> +	if (IS_ERR(link))
> +		return PTR_ERR(link);
> +
> +	if (sd->flags & V4L2_SUBDEV_FL_PM_LINK) {
> +		devlink = device_link_add(n->sd->dev, sd->dev,
> +					  DL_FLAG_PM_RUNTIME |
> +					  DL_FLAG_AUTOREMOVE_CONSUMER);
> +		if (!devlink)
> +			dev_warn(notifier_dev(n),
> +				 "failed to link power management of %s to %s\n",
> +				 dev_name(sd->dev), dev_name(n->sd->dev));
> +	}
>  #endif
> +	return 0;
>  }
>  
>  static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
> index d256b7ec8f84..9f64b10afd10 100644
> --- a/include/media/v4l2-subdev.h
> +++ b/include/media/v4l2-subdev.h
> @@ -972,6 +972,13 @@ struct v4l2_subdev_internal_ops {
>   * - Multiple streams per pad are supported
>   */
>  #define V4L2_SUBDEV_FL_STREAMS			(1U << 4)
> +/*
> + * Set this flag to keep the subdevice active while its associated sensor is active.
> + *
> + * This is intended for ancillary devices, such as lens actuators, whose
> + * hardware state or physical position cannot be retained while powered off.
> + */
> +#define V4L2_SUBDEV_FL_PM_LINK          (1U << 5)
>  
>  struct regulator_bulk_data;
>  
> 
> ---
> base-commit: df2908090cda368b01ff43709f51890076c56157
> change-id: 20260911-sensors_pm-787eac01aa18
> 
> Best regards,

