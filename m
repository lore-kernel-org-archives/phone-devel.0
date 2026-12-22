Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951820;
	b=i0tbxhqp9SCFysU8q7hw+QD7mb5EJ5c3HURxGjIrrpGvqHTAUd+r/s4QGc0dcDRCe/s2
	 GBGBenaGS46Ish76Ayot6OwrK+2hmTuaBgs2elvuzWeSLSF0qnPiSboLPcmBCyRjB1HdQ
	 fGINeluXc7l1tJW0ITaFC+jt6Z0b+9q4XV99TLEMn1btzISpQaihw4B8Wv+G0ndOhfXU3
	 K8NzPAyWLd4haneFkxgQQA1bqB0yQkJ6PHkTStl/CVDBm9lXGor1Nmzvdzf1Y9M5EtCte
	 fFhjHwU0HjjkGflrCm+Qe7HfbT18Zrr2wBa2+U5NYGnMZ+cizs//7560z2hqt14Kvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
	b=UfKQExDTUZUpZs/unYMzkbza1enSCdFtFW3SWuVtNp5YpeufhqHE+5Ew2W5G77+8Cb9h
	 QmUzkeMc0eOWLZNvqdyzePTliSvAS/wPLNjz9L/IqRqKS892ow24YsFJ5GVCuclxvO4te
	 o2eazN5E72CtoYzgrzUiQkx42J/FULqu2wxSAe3095ahhnHog7JMBzB2puGXW09hFSdDC
	 uXxSjKsBrGDhjGp4VsQRbEs02lthTQ99ZCc3LLbuxQhtyv+L3NPR6ntEc9mUOv1qC/zmO
	 Q5mkBo3p2T143N/NPQeIcee+zjF5p5240OwQr1O7N0zsiW0DeFWXxRXGWgRJcG0Nl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=2dsGeN1X;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC23606A683
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC23606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=2dsGeN1X
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f8a10782so5733766b.2
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797951817; x=1798556617; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
        b=2dsGeN1XU9pMeMwO0ogF75p7gph4mlyBgc8ydQM25HbD439qRow9pgYuYtGapbv3Va
         ziwYtdaQ9iNzrzWkwbjdln+4yxlmosV79rnKA6c4hbHT0zbJlZ+bLcP8/RmFvuBDS5rx
         vzv3q2fwcN9L0Z4oSVtauE97plsnfH4ja8BaG4L/e0v1nDOgmSNlp3g4yoWVVRPjTvz2
         EkKWLMgQzDAhgmX1zrubsxmkIfvqNbwnI0EHGwMMAV6OsGJNaYOx2ich+3IlOzzFPl16
         GEL+c/NF2P49RZU9HPlIWH0ubJagxbInzrklR1vbXowwoWiR3+3iepC1HNrJwmKCsPdT
         qUeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951817; x=1798556617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
        b=a5/WzwsBPZb4gKMy+y5OwIlKOqjCmnATv+SNgzGORnppBFh29uO5O030lXZ8LwTjse
         VJ8G+ZqV5ZCnbvPbIs+ReKr195dIRuNHGARwhE9CmTtY2JbbJtIpEX1XOy8pqLSxnV+L
         U3PXqUFrVAU5mJ3jwd6AC8NKVI5PqTPmu+IlqNLE46u2HILFkne8x/6mW3WdyS1961I5
         cfI099Iktm4uZgSKHknvVbV9Tb4fmF7sEj7JunW3uqvU8cFiIW7XlcfwUneYXu3OmUCz
         AWvJtdxjNt8RnaiE5LhK647rX7fRihPxQ96zl+7w0gKzq/cYHoMzUOdj4Pi0aqMkS4Jh
         D4yw==
X-Forwarded-Encrypted: i=1; AL+hErEpxan3KBkcyF0JZTJSMls7bVNxsMtxrk6pJYqVq4CP/c7N92f1hZ9WLp/EZmn43qRJd+ToEnwM1Zpw8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgZkwM+AacwUwmBn36fJjThmrUBqo1yheOCyGoCjL/0UJLMpsS
	KFx+p20CXl5sXmqBF34uZkvYNpMfBLI7q8UZ62kJZB2f35oORKApUGXJ0t+t5ynGhOI=
X-Gm-Gg: AZFdTZejh6mSjx74Ldi24EGX5qS5AT/9+Z8scof/GEJzQBz1/S3qoniw8HEFFKGTlUh
	dTX+UVoUQbcsW2IRed8u1mwNTHkXiplkytyoTFNMc9QN740XAmXAY025q1MjWBsMdwoNwEzLudo
	v3wRwT47/fSpiHb+FoHzDSZk625fpgTu4JKG5HuquNo4XYtEA1rqaUKPoxS/cFnDxiaUWxVVDqi
	390Rypgd6mLOQBCsTMnAivcxkabKK6mA/LXgMh8FCuGVFDyQ3a7JTQD7ocdK9sA0/82reA8+0O4
	hsEUnPtuk2aQBZZ2/phT5awEmgJ/FJba43He/6NMLU2AXuzMfCmOhJRur+LdmjlO+5czm8vL+OR
	vKkAI4h/x0ZsGyOjdIwl058ZzizHG8aWE3cs4yK5e2JLOVBqQmAklS9GcXCUkvOgbiGvejlX4M0
	4+tJJ3FDVAnV2mfJkwWWIhUKYKKBjINBJd62LSi/mBrBgLxN4sygrFfdteb9z5ScErvhHYxaTdj
	yb7LIH8ONr1MWrxpDvMG7J9txoJS2aKuf3rV51o0l5O0zUsZ1jnpAfJeN8O1a13t6yH4yVRoPvw
	YlP8PaN8bgzrq+5WnCsaLvj7hfBWsmENtGc/TZZrlbzraREEkYORT5YBlpnWdvjGB9/2KFKQhNs
	lTDlYbTJy+H/A2A3sFefUagWepRITouFBvPzcBheqjQ==
X-Received: by 2002:a17:907:c28:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c59ea7f8808mr166361666b.19.1797951817212;
        Tue, 22 Dec 2026 07:03:37 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm249316066b.15.2026.12.22.07.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:03:36 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:03:36 +0100
Message-Id: <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
In-Reply-To: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>

On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> and the display panel. It can support lots of functionality for various
>> kinds of 'display enhancements' and can be controlled via a one-wire
>> protocol (via the 'wakeup' GPIO) and via I2C for different
>> functionality.
>>=20
>> The basic version of the driver makes sure the resources are managed and
>> the chip gets enabled and disabled properly when the display panel is
>> turned on and off, to make sure the IC doesn't use power unnecessarily
>> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
>> without further configuration.
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>>  drivers/gpu/drm/bridge/Makefile            |   1 +
>>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 ++++++++++++++++++++++=
+++++++
>>  3 files changed, 236 insertions(+)
>>=20
>> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kco=
nfig
>> index 43f4e0cc9bd2..e970614e523f 100644
>> --- a/drivers/gpu/drm/bridge/Kconfig
>> +++ b/drivers/gpu/drm/bridge/Kconfig
>> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>>  	  The PS8640 is a high-performance and low-power
>>  	  MIPI DSI to eDP converter
>> =20
>> +config DRM_PIXELWORKS_PX8618
>> +	tristate "Pixelworks PX8618 DSI bridge"
>> +	depends on I2C
>> +	depends on OF
>> +	select DRM_KMS_HELPER
>> +	help
>> +	  Pixelworks PX8618 DSI bridge chip driver.
>> +
>>  config DRM_SAMSUNG_DSIM
>>  	tristate "Samsung MIPI DSIM bridge driver"
>>  	depends on COMMON_CLK
>> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Ma=
kefile
>> index 15cc821d85b7..597c443da235 100644
>> --- a/drivers/gpu/drm/bridge/Makefile
>> +++ b/drivers/gpu/drm/bridge/Makefile
>> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge.o
>>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/dr=
m/bridge/pixelworks-px8618.c
>> new file mode 100644
>> index 000000000000..eb0ca8941a83
>> --- /dev/null
>> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> @@ -0,0 +1,227 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> + */
>> +
>> +#include <linux/cleanup.h>
>> +#include <linux/clk.h>
>> +#include <linux/delay.h>
>> +#include <linux/err.h>
>> +#include <linux/gpio/consumer.h>
>> +#include <linux/i2c.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/regulator/consumer.h>
>> +
>> +#include <drm/drm_atomic_state_helper.h>
>> +#include <drm/drm_bridge.h>
>> +
>> +struct px8618_bridge {
>> +	struct drm_bridge bridge;
>> +	struct device *dev;
>> +	struct gpio_desc *reset_gpio;
>> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> +	struct gpio_desc *ready_gpio;
>> +	struct regulator *vdd;
>> +	struct clk *xin_clk;
>> +	bool enabled;
>> +};
>> +
>> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge =
*bridge)
>> +{
>> +	return container_of(bridge, struct px8618_bridge, bridge);
>> +}
>> +
>> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> +				struct drm_encoder *encoder,
>> +				enum drm_bridge_attach_flags flags)
>> +{
>> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> +		return -EINVAL;
>> +
>> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> +	if (IS_ERR(next_bridge))
>> +		return PTR_ERR(next_bridge);
>
> Should it be using bridge->next_bridge for storing the bridge?

I'm really not sure what would be better.
This at least doesn't seem to be a requirement from the DRM core since
this works totally fine.

I also used this initially, but my clanker said the following:

> There is one refcounting subtlety to watch with storing the result in
> px->bridge.next_bridge inside .attach(): drm_bridge only calls
> drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
> px->bridge itself is destroyed, whereas drm_bridge_attach() already
> takes its own reference on the downstream bridge while attached. If
> .attach() runs more than once during the lifetime of px->bridge=E2=80=94f=
or
> instance, if a later MDSS component returns -EPROBE_DEFER during bind
> and unwinds the encoder chain, or across component
> unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrites t=
he
> previous pointer and leaks that reference.
>=20
> Because px8618 does not use next_bridge outside
> px8618_bridge_attach(), keeping it as a local pointer with
> __free(drm_bridge_put) (which ignores ERR_PTR values in
> drm_bridge_put()) avoids any leak on re-attach, matching the upstream
> nwl-dsi conversion:

Regards
Luca
