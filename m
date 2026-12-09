Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849246;
	b=d4kp3qrL045kQl0X3mS3/7yZ4qiraxUNopWJqBjfYNcfuKYX+hJ+y2G7P2nXuNgExdU6
	 m0wGyizK1cPlblV11S9g4696zLfoHPW9qfh9voNfO1vmc6V+UZ0KG3PktVMOBwsjCinTB
	 YDNcKlFFDNi33HzFszI/anlBzCRxyA6tbx2blQdRzDMCgOatd4PgB7qitRPOBlst57TgL
	 KccfuYTjYRRtoGPpygv2u1C/mLnl9fYah9M4MUTw2UmN4z8CuXusI4QF3pnNlilcc/McA
	 TZl/7YtJhMCMMIKyX3PwktNRyB7gM3HG2DnxYnzXsr7gt7gvZSdTp+FtRxFv1dyX3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849246;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kI/R0U06XqnUOhBW4w8M82cQf9squkXeXVlE3AB+qmk=;
	b=UZsrCJAObPbBt8yVpPOB/6cqwOLHv2BkkwktgrAXg57txbXkEPzAjkWLmCAT+4B9kV5R
	 jQp7WJJqPl6lRbdABK5uy08uRZOO7qr+AW51h016EVZnQLS4bXMMt5dmcQO+tFdE381nN
	 fk3nVFEfkWnEfizXherIeOf8wbnuod5q20o6qWL3TE9npVffHnS3qZzr1LAMdUBy2GL71
	 P/MW3Q+jJ84wYMvJJoyPs7z0J1uBkIxyTdYciyx6ESFidUcwOZ99jNUWbYHHMu8lvQcCc
	 ZIMUEtI75jOD6Csks0qFlAW0iYglyxXRPbPheBu8mMHNhFYRM+ZR/vEfUsl8IUmxyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=csyFR1tC;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC65606A32A
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC65606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=csyFR1tC
X-Envelope-To: phone-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xlE3j/5XFReioUCP0fgg94PfeSb1zWdoKCrn3FblR1E=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796849242; v=1; x=1797454042;
 b=csyFR1tCDtv5ooW/j7BjtA2iITzSaMXP2BHxEdSQDuHKz4ep/m69DEFmuXPmlxthC/EDmFLH
 TfOPbba2dyqNpMBrIevmnfoAkFrg5zzjx1rwRdnBZC+g4jtFFzdCS3HVMPusomAtQNj3QADuyA4
 Bb9DjhUzzFrbjvMQBTcezSGakVYOmuM6ctvLVT+UmLIvF54gPAcNVxGHm2TC3CXTUcb5rAJAcfc
 pjpoAPRKDDdCkjRG8KGsqrdJtY9jAyCEsb2O9iZzBf1GYH6aIYb7RpIdLKlow5v266TP8OX4UyY
 icfG8Ueb13K4aNIJMv21o5yBVioKkOB4ST37YFFQqPTzQ==
X-Envelope-To: phone-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 21ecb9ce676c365b;
	Wed, 09 Dec 2026 20:47:22 +0000
X-Mizu-Trace-ID: 21ecb9ce676c365b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e61c373b-c810-402d-9d22-3fb54769c47f@packett.cool>
Date: Wed, 9 Dec 2026 17:47:14 -0300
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
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, ~postmarketos/upstreaming@lists.sr.ht,
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
 <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 5:06 PM, Zhongyuan Zhang wrote:

> Hi Val,
>
> I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
> is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
> same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
> of per-rate DCS sequences. So I have the same need for the mode in the panel
> ops: my local driver is a bridge only so that it can see the mode for
> 60/90/120 Hz.
>
> Are you planning a v2 along the lines Dmitry suggested (connector state
> instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
> to test it on this panel, or to help with it if you are short on time.

Hi, so Dmitry already took it over :)

https://lore.kernel.org/all/20261008-panel-atomic-state-v1-0-b157fddb8de1@oss.qualcomm.com/

That's the "v2". My current WIP 
https://github.com/valpackett/linux-qclaptops is rebased on top of that.

> One more thing that may be worth keeping in mind for the design. The panel
> is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
> (for eDP PSR). With my bridge driver marking the connector self-refresh
> aware and switching the controller to its idle refresh mode on the disable
> that enters self refresh (and back on the enable that leaves it), plus the
> DSI manager keeping the link up across it, the phone drops to idle refresh
> about a second after the screen goes still and comes back at 120 Hz on the
> next frame. On a still screen that is about 90 mA less (-25%) than staying
> at 120 Hz, with no visible artefacts. For drm_panel this would need the
> atomic ops to be told about self-refresh transitions for panels that ask
> for it, while panel_bridge skips the panel ops in self refresh today. It
> would be nice if the new ops left room for that.

I have also looked at making self-refresh work with DSI, just recently.

I've actually needed a few fixes inside of msm, it was a bit more than 
"just" marking the connector as SR aware.

I'll make sure to post an RFC series soon!


Thanks,
~val

