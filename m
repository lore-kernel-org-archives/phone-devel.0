Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439216;
	b=LMHolKcduBCyGqgC3RxlxGKuSNrybM4OwzSdtZB47gi1rkF5taA6J+gVMi/y2X3D701h
	 T/HFofhB0Pumupwg3X1lUun0KrQx9DNc7Kb9/bILSaAqfP9yFbOP4M4XtS7w7x6Rl8fzR
	 QrHdYD7q/OUKHCxIg4saKePKCbMhnfrUMwuDfSDtuGMHHvhTiJe80QmXuGRZ4PELTjQS4
	 ZAWc/9RyCgE7Qso4jgWKjo52t/JznPWAEqTEfu+v0vLkmtAKYGmTXzyoWQduJu4qWlBQx
	 1rdDQlNJB/wl0oUCOy/9DqspBgiFIx6GLGXoSBJsLJF6ISGiN0y735lOcOmVdDfU05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
	b=vyFHHeUNEUip8E458oYQfpyZCFF6ZeHWDklLHhvn/N+fk43iZFV5a4pNRBoVBJTfLCF0
	 ys6xofiPcQ7oHjiyZZgXd11koOimWQJA/VFJXaDcNOBOzVnZY0eum99UfOZ2yN2YOIQs6
	 ED0dVMUZky8akYgPfP3wWdxCl3exyXQeL2xvz2LG6p96jbcLxE2x0wx0Kh774soqlvsQ+
	 V/+yme89NdoaDSNy7pjfVrdJ/h852eyHMDeFQouABsDoKTfqW6YR6mfscMl2QccrePOQa
	 GPxeUjOt58u4SXny8kW8LiKWdq69Zryu+NuOdHimGA6ZZ47tcPGWZXi+mT0RgwSKr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EO6oYgU1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYAAxRlo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A25606A685
	for <phone-devel@vger.kernel.org>; Mon, 28 Dec 2026 06:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A25606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EO6oYgU1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYAAxRlo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pIbO3817562
	for <phone-devel@vger.kernel.org>; Mon, 28 Dec 2026 06:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=; b=EO6oYgU1w/0H5n9j
	SRaNTzj3pCnU/wb0Tlam3TCA4G+iWyL6Wn/PfFZpnLGTfBh04dV1IBqQHDwbEllz
	k+NaasYhrnU2AcBLl+0Ln3YvkULHDwZNswQMqdGLFzHXhCizYgzsvRe7w3W8unFd
	RwgWj9cz5Bz/JEHZiHXDO2Xh0wuGO6lON9K1dpaLUldNSJv1zZl8WxuUkfQ3VoU7
	3vNrVlMg8t2cUER5eODVxWKfnsuTczvb+2yPz7GNnwybWW1vTGoIHS8oF4wz/D4a
	MDg5dQKTPStG7t0fPgLB4AXn+0hcYcEkS9RmupKOdIeIt/ZvFhf0ShQQ0l7j8q0l
	fE7o7w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym6ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 28 Dec 2026 06:26:54 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso43640915ad.2
        for <phone-devel@vger.kernel.org>; Sun, 27 Dec 2026 22:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439213; x=1799044013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
        b=aYAAxRlokMka6AEhSt0Hm/QgUrZLa+JDT98nlVmlbn5RYYAyoCFZ4S97yooYMy1rox
         muG9TynG2jOs7HLjmCLLKSQ3CoJ5/TvpjOaOF5dMPMT4M1vf8Kzba8Tby5ZP5JknSKa4
         StWDJDtoRJSXwkffMIpItiPxIij+bzZ4hVJHQp0aNocjLk+GbZMr0nb+7NmpVfCJC3HM
         dMiZr82OFNURiX73dtT7PSI1EONU9i30rIFZbIgOP2/QAwhYJMWJaz2cEwsDJOoSrcKY
         uMt4NhL3xSldMspeOTXy7RPyZCQrhPxSEv7zhC4QtHtwEPIRb4Mk96d6ddQZu77bKtaU
         H+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439213; x=1799044013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
        b=Ipym2i6lY/jscJoI7qLduOWJ/9oeeCZ8G4Tary6pQ6Izg88H+eOyISkcqXa7qwhIF4
         HAtV1jFJucaar221qzK84mG1lX8hJEjxYWg5HyZrjwnhmTgw1hGcms9zIJMy3PV6Jg/h
         EgJZxy+k/K0oCW+Vrt+4ItSL9X4zZZG7El0q6xB5CGG+6UN7tQKTLztAuAYBWpWNZqa3
         OJ0BUQfaSu5sZANZl/kUeayP0snQHM6A4IQE07WA/pv+Nz369ctrjOiL6Vfp3rjJ8bni
         ejBfQfYFHk08w4Ifg6C0h75SGVEr/VGIL1uRcpyjqSTA41K5on8VsK4N5fDskQOvTb51
         6GXg==
X-Forwarded-Encrypted: i=1; AL+hErFFyrRlzcMi263gk6KTfIUrOqF0aUwU4NDwWQSdmvA11umZt/KtphSScJBIZhi8aoy4pDu0gsRmbuYS6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmB61VcFuclvbG2d6hVHdEM5D/nmpoce0NQXylVwBp63PoNDss
	3hqmCm0LQGwqYDOL/cpdRbB4Bi8GDbzRvU1JBtemEVWi3P8S8pGP2FS2KqC/TpSuanKNW6IHDhP
	MonRVArSoAODi+I+MR8JUVDXUqP8AfO4bLCVNpJ++NbtvCyEaUffn9x9PYsAN0wBygQ==
X-Gm-Gg: AZFdTZfuj4uRzsOILHmrnBW7frILKt9I9JGpv9zstoo+PPpVyJOiuTMDhLJjZLiRUDL
	c46gz8uuNK82NHT6zylwxziiIwWvy8ZUGaKWuu4Dz1scGkHXwWCyqs3YLS/hPXyObxKwwPixWxj
	wL/Ri/xJmvW0NewaTnsjAdDKcq8zN99vDZGN1ehlEjHTA1kfABJyTjMsHsUT6u9dUZBKqXel0V4
	awccHbN53O5WuSBxrYe1xFb4wNUGzpgycCycLa+3TddT602Rx6ehKPoJIqSNGvmAWBqzIxhiHdZ
	3Gz9FQtEfqejtmlyMIbXySVZdaXKIBr7TDD88L7rR2+8ZA+Kbmqa6lziU7BcDx7YSu3HltD/guP
	BQVAM+SBWuj0YEwLmZZpHDXNLMQ798zZn+WEZvkJl37q5NBG0qErHFQaZKGdweZLlCRq3KYRg9O
	lpSBBK+KwJKoc=
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr13708111a91.35.1798439213219;
        Sun, 27 Dec 2026 22:26:53 -0800 (PST)
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr13708091a91.35.1798439212716;
        Sun, 27 Dec 2026 22:26:52 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm42398164a91.9.2026.12.27.22.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:26:52 -0800 (PST)
Message-ID: <01115cf9-a0eb-4e77-b3ba-8f62e7a087b6@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 14:26:45 +0800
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
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998
 haptics driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        David Heidelberg <david@ixit.cz>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        phone-devel@vger.kernel.org
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <e2198b0a278df12f939c0264cdf6be2b@gmail.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <e2198b0a278df12f939c0264cdf6be2b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX++3WajfW1wij
 erHBobFUTL1kmFOe5Iu0UjV5naDqddIUP0AKpl0M6PKRsMyA7YH41tkcTAW+UI0SZrgkEUca+Fq
 AVhEuxXZe9CpZnQgR/wOQ/36c9ptJhw=
X-Proofpoint-ORIG-GUID: Gw2r_BEksLJn7nGt9_Xbc8fUuiTxk3KN
X-Proofpoint-GUID: Gw2r_BEksLJn7nGt9_Xbc8fUuiTxk3KN
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b32012e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=qC_FGOx9AAAA:8 a=CK81PnlbdnFMVnUQ-NwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX+RX35d7oFHd2
 A+B75hdh8o+QWj9gooAIO6Rrf16GJihevL3mx3TYaru8dpExXkInQtgbVxtgYNJ9MsVRcNHbHSr
 d9pzhtPEGMA9eqUhKBVFHJpLqGGFN0T1nSuFyqEF50erpapRmjcwt9QtcjWGRK6wa6EhFzqtFvN
 MVZ5BjUn5bhOiLcXgXKgXBHdMg/ypQcbFfe24A1K+y4jV8YOq9JlJGx3mirEsFBkamHBzpyLI2i
 F401GCIYJlJrXNvWZaSSUhE3HYNQ6FkJbWXOsVQH/vvMZAI5RZf1CWKTZsrFXc048KyIKw71FG/
 D8RZLpqOt6HtLnIqgzeMntg607ieDSplzmz5kosGyR6PU9PrcB3BNkBNanxcebjceauE2/041dH
 /g7dXgOkVTpNe28NkQIhIzBYeYSETWToCCos6FuoHVfdKPNOluDtdPcDCXXGkWPCQXSw1G0sAI2
 sQKInrEzAXktq5KgjZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1011 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024



On 12/1/2026 12:48 PM, Dmitry Torokhov wrote:
> Hi David,
> 
> On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
>> Add a driver for the haptics module in the Qualcomm PMI8998 PMIC, based
>> on the downstream qpnp-haptics driver and using the input force-feedback
>> framework.
>>
>> Both linear resonant actuators (LRA) and eccentric rotating mass (ERM)
>> motors are supported in direct and 8-sample buffer play modes.
>> FF_RUMBLE, FF_CONSTANT, FF_PERIODIC (FF_SINE and FF_CUSTOM) effects and
>> FF_GAIN master gain are supported, with requested strength scaled
>> linearly between 116 mV and the board's qcom,vmax-microvolt and timed
>> effects stopped automatically after replay.length ms. For LRA actuators,
>> the module's auto-resonance measurement is polled while driving to track
>> resonance drift within the configured variation bounds; ERM actuators
>> disable auto-resonance and use the configured sample play rate. Active
>> braking and short-circuit fault handling (which shuts down the module if
>> shorts persist) are supported. Audio and PWM waveform sources, overdrive
>> and multi-set waveforms are not implemented.
>>
>> PMI8941, PMI8994 and PMI8996 carry a similar block; they can be added
>> once tested.
>>
>> Based on work of Casey Connolly.
>>
>> Signed-off-by: David Heidelberg <david@ixit.cz>
> Thank you for the driver. Please also mention PM660 in the commit
> description since the driver adds support for qcom,pm660-haptics.
> 
> The biggest issue here is that the driver grew to over 2000 lines mostly
> because it uses input_ff_create() and implements its own asynchronous FF
> scheduler (effect array, request queue, spinlock, and multiple work
> items). Since this hardware has no autonomous effect memory or replay
> timer, please switch to input_ff_create_memless() like the other
> vibrator drivers in drivers/input/misc/. That gives proper handling of
> replay.delay, repeat counts, FF_GAIN, envelopes, and effect combining,
> avoids hand-rolling partial FF_SINE and FF_CONSTANT support, and drops
> the custom queue and work races (including the work()/erase() race
> Sashiko pointed out).
> 
> As a heads up, I am looking into reworking the FF core and ff-memless to
> better handle suspend, resume, and "slow" (sleepable) memoryless
> devices. There is no need to wait on that work, though: a slim driver
> built on the existing input_ff_create_memless() with a single
> work_struct will be straightforward to adapt once those changes land.
> 
> Also, is there an actual userspace consumer for FF_CUSTOM? Right now it
> exposes an undocumented driver-private binary format (1 to 8 s16 values
> restricted to the signed 8-bit range, and -1/-2 end up encoded as
> negative zero 0x80) that is also incompatible with the layout proposed
> in qcom-spmi-haptics. Unless something depends on it today, I would drop
> FF_CUSTOM from the initial submission and discuss adding it later with a
> documented ABI.
> 
Hi Dmitry, David,

Since you mentioned the FF_CUSTOM layout proposed in qcom-spmi-haptics,
I'd like to explain why I want to keep FF_CUSTOM there, and check the
direction with you, including a layout that both qcom-spmi-haptics and
the PMI8998 driver could use.

The haptics block in PMIH010x has an 8KB FIFO for playing arbitrary
waveforms: a sequence of 8-bit samples at a configurable play rate and
maximum drive voltage. Some older PMICs have a similar FIFO mode with
less memory (640 bytes on PM8350B, 2KB on PM8550B), and I plan to add
them to the same driver once it is accepted.

FIFO streaming is the most important play mode of these blocks. It is
used on many Qualcomm-based Android phones, where OEMs define their own
waveforms to suit the LRA fitted in the device. The vibrator HAL shows
this use:

https://git.codelinaro.org/clo/la/platform/vendor/qcom-opensource/vibrator/-/blob/clo/main/aidl/Vibrator.cpp?ref_type=heads#L189

To be clear, that HAL targets the downstream driver and is not a
consumer of the layout I proposed. It passes a structure holding the
play rate in Hz and a pointer to the samples, and sets the strength in
periodic.magnitude. I plan to adapt it to whatever layout we agree on
upstream.

I agree the layout in my proposal (in qcom-spmi-haptics) was not good
enough as it exposes register values specific to these FIFO-based
blocks. I propose the following instead, and I can define it in a UAPI
header and document in Documentation/input/ff.rst:

  custom_data[0]    format version (1), it could be increased to support
                    a newer version when it is needed.
  custom_data[1]    rate mode: absolute, or relative to LRA resonance
  custom_data[2]    rate, depending on custom_data[1]: units of 10 Hz
                    (absolute), or samples per resonance period in
                    units of 1/8 (relative)
  custom_data[3..]  signed 8-bit PCM, one sample per s16

Strength would come from periodic.magnitude, scaled to the board's
maximum voltage, instead of a private vmax field. Out-of-range samples
and unsupported rates would be rejected with -EINVAL.

Does this direction work for you? If you'd prefer a different interface
for streaming waveforms, I'd like to hear it before I send the next
version.

Thanks,
Fenglin
