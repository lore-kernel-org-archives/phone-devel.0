Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951104;
	b=wGjTFpVfNG91YdNrOsRl0Nk7V66KgQ+CKePBzlU+lvxSyza85Vt9rWfVPC/s1ytq4qF5
	 Lp+SmYC8ooVDX8ifGAT2rcw/i7wEuafWFrd/2NmSr3U8mVeHCO5kZ0gsTIpIt70DlRjg6
	 8thE2g8eKhRQKr79BIdEO/RMnw20mDW3qigkFHUw7DQKNOsE6kjoNUICXRoxf2mqZUfB7
	 QuibvZqvCHwn4u/vcOLBYnOurwBsqEStuxy3uFuO7h9kFzd4avhbVlhDziMhrrMQHqSEg
	 MTM3e3JUk1u8lNr9S0ebTudXFOjCtW+wNv1+J+aqfmfcBly3TRwn2XBDIl0yeoL0uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
	b=QtDrKGYPdfTstOZSrVAf8STEXeflCvve/iCk+Dt6HZe8YNJ0DVYXCgAgGMvjMx8wHqDo
	 FzGG6ViLxar68CfbYQ4I9DpMCwwiLzgRBYuW5lzoAgO/7KlUVeZACFPXuGGZl+lEmygzT
	 nxCS/wabnFv3rMFHXdilmUpcHUOeZArqK/fBkmIhlorAMr09inNIWOD6u9cuwwmILrQFg
	 sexXg0nTeH15DnkBXSqCIqy7m/fpR05YebcmVMPMrLr49UDu6pjgRZGOOhawSr8kv/7oh
	 K+6F0AfWZvDafoOVSXfwDDsZC2zhXgugOE7NCeATud+yDTIDkeUh/t1oOfJkfkuSntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iV/PtiNt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FHLMyEzU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4200606A31A
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iV/PtiNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FHLMyEzU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELWpi3716703
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4f54Tg8M8EdTUknAnL/K6VLg
	5WoczKywe1E4rtUG5Vw=; b=iV/PtiNtNghCQao7Fc8Mqql2BCLqh7O+ZUdAnV88
	WPMccy/Qixw+/kNqEhg6Pqkqjyo4vQkjCpwyUyo7iHJpnZCK4jZivK3BnKOCHnW6
	CqLLmEMQH/p2Di0KdzTQG2ptIgCtZx3oMQMZq9gdN4WZHaSAdsb9zR/aeqGQvToD
	OV8usGCf7eihLEPKAmJJHWNJ9Y+mn3QLwpxR1R0WtDkZKtAj6wg6ydkv8uiLQc3o
	S5Tg0hzIRRQV7ru7WAdK1NIifxFgLk9+wyXRzH8cQW4Xmak/kp+VpnMQWSjqmXBb
	384jPOBxA+i4MUXQplnzGYNfYUlqICg8pMa8AjbIoArdLQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29a31w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:51:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso200461585a.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951101; x=1798555901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=FHLMyEzUrTYEuC8Pj+Pc8cC4EO7285M+hMXievziHsvA41MX1+SrG1xSQo0ndp7+Pa
         lTzXG0X0LrF5hg64nzGiiZuaaRZxwNme8QvuuabUmFPqCdIya4ITa3TmnWevSr96540W
         kiypdtz+tc/5AHwoSzIj32N4T0dK0S3Tp9z5HRLW5xPfvJL7B8wlVN6JbK8f/AH/U/Kj
         cruHsO+51Z0r+/B0BM8v3VWaivQky20kJfXQGSa0PD0R2l6HJbAmrrTqBXtSY0vvL47I
         iKXhG1GWSStvcUyfvHmodhAEbTq5/DH2MPN8PypeyjexAdcL7CcAqGSNnBvpuL43GYMP
         iIfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951101; x=1798555901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=qOWsgHPaIW67zxOVuIUldsZccRMlIyR0hAGwbXyh934xm09ZLRY0byfFbnlxssfenk
         2iFjqIQiKkRxyU57zyliDL67getZSXqrEOtuDj98p7+xmr4Q/Zh4LA/Isdcd4jz334xQ
         4pPzZ4K5sO9hFonUGuHNcXOg6YPU4P8qzgUrgZrpYwvfefkUA0WfXFuY7ANGkBbim+YS
         h3xDW6KcT3LOPxAyzU9XK2FVv7eVzdh9cbMY/OkReNqQ58ks9rCIJMuK++t++rbWSv2+
         luqCLyn2DHSFqkJIVFoGqocftR8Qm3Qj6O01fkwOCKd2BhNvPU86FDifkGIkTIqiK+fB
         MllQ==
X-Forwarded-Encrypted: i=1; AL+hErEDGdY4SGHMRoS8HjIq14qBgl7Lu0xTPfia2rTUi7fm6KyDwJudhFas1Atvlkp3NC2eEMNc7UhY+m8agA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4NHOCbc8ktNUUAjIfLTA7BKGRXVm9xNSGkmmuiZ644fTxsc/z
	MAdLWnD0S5CeHcNSgowAk8AqHk8BIosmdXXrtkQqKdSDCbh1pw7/VahlwYwaXphhwvxYAS4V6Z/
	4UjFIezAxA3Ucl4fgwdvXnIRF21f/wu9j1tgV3RU6PhoIheFGq+0z16U2N+n1s1haiA==
X-Gm-Gg: AZFdTZcbwjsYAK0E0BDw8iupU9ARGNYoVNfX8oneS3QB6G1idilUSm9B8AlNUWcHa5h
	kOgxpVUkyIis+HU1CTSKZwLLCskVfAZUp8PTGKoKlrBiGuY8wKtDkeSpr8g84aNndJEcvuGFSpT
	ncP0S/7dL1+jM3SW8pw8HwvKhGO9sl8TJKa2BI0ilqo+7NKJH+EAP4lzXZRfUmAKW84tRlE64nx
	KR+BKgPGZeaonihRjAijo3JpLDy+ahU5AUkIM5o1y2ZmYkmV0VLfvqKmefM54hPmwTNHlUPT9PP
	OO6cnd0rA4HApS/+PFy8yOyATlkK9glMsWt3q2fySOlm352gMobwLxYjbI4Ma7fvg1JeWWY/y8S
	KQfgC+Oz9BTKKWmEaj1ldxbs47bYSlOSIRGghdOpejfOsc/omEZkdKlLLsPYLBrXnSdp3KqYeHH
	3M9tmUa3CzuB73b5eqwxmFb8ushmNQ8xQlsTK80lVcWcHxBcnYlFM81j3WGuQff18+qHh502/I
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283485185a.9.1797951100998;
        Tue, 22 Dec 2026 06:51:40 -0800 (PST)
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283480485a.9.1797951100440;
        Tue, 22 Dec 2026 06:51:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d66c3sm1992211e87.7.2026.12.22.06.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:51:39 -0800 (PST)
Date: Tue, 22 Dec 2026 16:51:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Message-ID: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXygLeh28JyucM
 QfhkJT88P1JI28Zlrv/SJOKj2cX9npqyBOyte2EbULAfZ0osar7hPmUPr8F7q6LZK+jUP9q4Eb3
 F/NheKAu4lHrmjZfcrzB4kK44Nnp+u0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX+OSFnIE9YpES
 KwunUG8rgdbtUkhPuj0ZhmjPvEBxUvuE+7kmbPeQRbT+/I3n2lhTNwjiRryofv7vF6nrUNDO335
 8rgGRd98U21hnuuxA18rDBMHdngVqM7J6RKI2GIJ2/aSHFo84XmvYyrC7beMz6db3HMfCDAsjjx
 hhHasHAvOnyprwoTOxiGi08H+2sqsQPVjUJsWsOTS7bb1gvOoT3A+LV5y/jk7SGwg1tMn+3o5iZ
 u2WsQ6E1vaqcV6qaFRneQCXrJWEaS0W4O2V+2G4UGb5/yoBnidJW/NgenipWA5sTUqeo94TMf9M
 lqS0z1RfEdRk8brAsG+uy4uC6bAE9/qkXZxY3B3lLedgxz/n62vomK99GLL746hPnZpgtv7E7KC
 LRGIAzSvZfvV8EXtf5A6TaN1Fz/6YwiXVwDTUYyVJd79sKKcJb7BSWs4NTb3k8xON9OL65aWU5R
 OeJBnUBG18FefkICLEw==
X-Proofpoint-ORIG-GUID: r7FQKM9CcraLOFCxzdiFkYxOPX5tZhMn
X-Proofpoint-GUID: r7FQKM9CcraLOFCxzdiFkYxOPX5tZhMn
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a8e7d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=6H0WHjuAAAAA:8
 a=CevhCPv49VB_4WOXI44A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> and the display panel. It can support lots of functionality for various
> kinds of 'display enhancements' and can be controlled via a one-wire
> protocol (via the 'wakeup' GPIO) and via I2C for different
> functionality.
> 
> The basic version of the driver makes sure the resources are managed and
> the chip gets enabled and disabled properly when the display panel is
> turned on and off, to make sure the IC doesn't use power unnecessarily
> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> without further configuration.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>  drivers/gpu/drm/bridge/Makefile            |   1 +
>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
>  3 files changed, 236 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> index 43f4e0cc9bd2..e970614e523f 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>  	  The PS8640 is a high-performance and low-power
>  	  MIPI DSI to eDP converter
>  
> +config DRM_PIXELWORKS_PX8618
> +	tristate "Pixelworks PX8618 DSI bridge"
> +	depends on I2C
> +	depends on OF
> +	select DRM_KMS_HELPER
> +	help
> +	  Pixelworks PX8618 DSI bridge chip driver.
> +
>  config DRM_SAMSUNG_DSIM
>  	tristate "Samsung MIPI DSIM bridge driver"
>  	depends on COMMON_CLK
> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> index 15cc821d85b7..597c443da235 100644
> --- a/drivers/gpu/drm/bridge/Makefile
> +++ b/drivers/gpu/drm/bridge/Makefile
> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> new file mode 100644
> index 000000000000..eb0ca8941a83
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> @@ -0,0 +1,227 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <drm/drm_atomic_state_helper.h>
> +#include <drm/drm_bridge.h>
> +
> +struct px8618_bridge {
> +	struct drm_bridge bridge;
> +	struct device *dev;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> +	struct gpio_desc *ready_gpio;
> +	struct regulator *vdd;
> +	struct clk *xin_clk;
> +	bool enabled;
> +};
> +
> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> +{
> +	return container_of(bridge, struct px8618_bridge, bridge);
> +}
> +
> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> +				struct drm_encoder *encoder,
> +				enum drm_bridge_attach_flags flags)
> +{
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> +	if (IS_ERR(next_bridge))
> +		return PTR_ERR(next_bridge);

Should it be using bridge->next_bridge for storing the bridge?

> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge,
> +				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}
> +
> 

-- 
With best wishes
Dmitry
