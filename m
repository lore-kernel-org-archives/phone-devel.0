Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131909;
	b=LUvXDrc+DV8cNdMu2U72doJOoDrIaLQJKLgbxrVtnZgAfRDOIq0cVM5ukGJSm+JOj7Fm
	 kfOPc+BnlfnQZJRnESieOfbPGQpvMSuXb7dsE05yKw4wOFgT3Tl+Yn6gJ4EO/6boWk3I6
	 IDCNyFIAMXs4nYkTvDUsagylsXn4hedPt+uKy5yqBDfeAtQFxHHZwQky5SnCB0tWMEmUv
	 WWTDcn3RSgCvHylsL1QIzhG6ZESffBSnUP2V0nulNp5BaQAnvWNJT0EvukimHLeClDm2v
	 Kf1zPHMbJiNI0M6aMPnDAIVw2wnEa+7CVbMkMRj+yAP2UzKwCxmsDD6S0awjU0AvF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
	b=Bp2b6UxepXXCt912PnftrtbweLDEYKBmgGH9VgH11Gkz2dMnqGW1OU4hWatQxgiXKKK5
	 grLXsg4IJBTafF/2nFmFcSiMtsgFHGHMfUQ+k73tu8FVYl/CmO8Mqfu7NTWimHAlwck5B
	 U3r3cTIVDllNs40IXljcRGC8J0WMxpQBsJjO7a6eGuTgHAs+f7UP3lML85pbpgR66Rc5m
	 bKpcMZnib5t8uEM3hBt8/9YdN2Z3PW6DyPqyYwV1Zc9Go2ChU/EdC08qy+reuc8ySP56a
	 d3pWLYpYI7TjOFsVjqXnwtOBUfwRxG9p4BYB0gxs3TLh+ghg8MSgtZt0JM6yOaevDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlmdNb+i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tv2XvxQy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70C0606A320
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 13:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A70C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlmdNb+i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tv2XvxQy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1VtI2471008
	for <phone-devel@vger.kernel.org>; Tue, 1 Dec 2026 13:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=; b=AlmdNb+iHUlcMpEM
	qFaS5Q7R4nvcl4qcAwLqva1ZIo9Tdbri568BMEmu3D3v0TDvGALXuSYoZbvKLp9B
	eJVaymVR3uEXHf4PFz4zsX9/JPjmCru9Xlt5US7uuaZJm9lShTamX14EXz8bb7nh
	VX72A9O2yCqEZxdoTahGyF+Krrh3uxXer3/bpmhBSwYlF5zBE23wrI1Dn8CQTqhv
	XuJVefKBEJ6IDeuOOfChL9VFBH2qGCr1Yb1ICpWVs946eUy48HbiBHLolS6eqL50
	ehFZmTxuCIFun+wPtgnKErcUTVKiCOP9+TJhzMC2d0kBPYRL+sqjIXHCXTZLSHo+
	FLlaqg==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32y3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 13:31:47 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6b1cff8f48fso467920eaf.2
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 05:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131907; x=1796736707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
        b=Tv2XvxQy8lfAZVOBPkAK/Qy1sHoqED7un5cxuXvVvddMQ0NVAkEg56x0Z9/dQmzKJO
         ecM2Zxy5kROs/oiiWcaWtZWIH0WTARZM6Y2Y/l/8hNONKGC1tyd/TC12uFyOCLe0snZZ
         MofrOTLBU7RV7dmmE4FWDQGJq07Iqe05AgH2AQOzGMDwrMY6WzezPxQn1uDPLIS9YxRg
         Nk93ySBmGwF3GLDniOG+kVhttibcCEHIC7lznUxupbzakbciTYbA4SdHCkMYBwRZFPEt
         bS54uncFHhys2s1cSu4/Fqkq1lVBCi8TcN3HkBP1bsC6IoqQnx9DRv1O7zGVrZnIxpmx
         qw/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131907; x=1796736707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
        b=BP3tnm3sINiV+R7jr4lMNHKo0vfQrs3BP9Qfi5hRtcIQ1fE1tCSpib1Pt755h2qN8e
         AT5WI8m3sRe8Rl/7xjO2Y6w1huE7wrMSt3GmrdOA877zbFRon7XTJSj49A9HAmO2TEm9
         Mi462PzVxvVaWkOxhFN8Ilo3bI9E+XsZcXLos2ra8TDtLV8QoRTP8ns0td7ozWh1jlTl
         YF9A6A2U5D+IwjDDGQKsI8Yv6l4m8YxWgLRsqXt5Pp8LSRW7DbUpPYGEteGzh7XGBNrk
         6ya4c1JpXh4NlWX1/O4mTxC5sIfNaA+xwD3ufrvMjprZXGVQ7yq7PJdvkowjGXOX9Qil
         4jNQ==
X-Forwarded-Encrypted: i=1; AL+hErFI7wRA1KgE54cim9GaukLu6//UAhOMc6nsX3qvZqfN8q9KGY0MIWo56fZM1zOKepRtcAFL8Jh+pGsbWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z0zKVKAVZ0d34b30UMeK11rahSPSZGRcNKtQUw3Zm0gk5JeWc
	QT6R4/GoscMhSHn75o9OlgyBtYjBHDsHYr9NKWtFpCkynLLYMpxveRrVRjUTJSAGGmCuaZJQqCi
	B0LsJz3fzG6lCXOlNOZqKglytvddV6U6g2CbnC0fnFlbJ4y7hDoI8XduYBPlkLlUtvLifeuvogQ
	==
X-Gm-Gg: AZFdTZe3SWY6vnpku/77le3QvDrQidvivzxqcV8zvjsCksNalRH1bf+9z0cgMcs2jbZ
	vBXLywUPwTaQ3DXpZZ1N1w7mq2xdS78vZLUE29Yt0QxFZKlJyMLMt5zxbfGtBIY9Nqc1SEIumIT
	tkl4ol0ifarCdAX7N8KKp0pPIRu9Xx/UJEwxsYqJaC/+y42R1L2iEkz5MGssEbvlp5oswVFaqjp
	3eaW1vEK73lQ/FRyH+a3aX/vyXc/+krO23lys1a1jgb3Gje+hUADvctZxQMUkU4aRLGDSEzUHEX
	7a/KI5ZalC8whnxjt1Zh8D+ol7NDX3DH4ZjRVL4zwCfOQELgQgG1CAzR/MZPwoBozcAXcvCHKU5
	cEpHsbJkqvneBjjK+rDgB7uwmzw0I69f30iqm6sisAzPQN8dIHn3MthAqkUYbEIf8lXSI3A==
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr35643301eaf.1.1796131906861;
        Tue, 01 Dec 2026 05:31:46 -0800 (PST)
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr35643251eaf.1.1796131906347;
        Tue, 01 Dec 2026 05:31:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1286470766b.69.2026.12.01.05.31.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:45 -0800 (PST)
Message-ID: <711257e4-bd6e-45e0-a4f9-689fdb6e29f7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:31:43 +0100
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
Subject: Re: Novatek NT36536 touch (SPI, no-flash): how should the firmware be
 handled?
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-input@vger.kernel.org
Cc: hansg@kernel.org, dmitry.torokhov@gmail.com, phone-devel@vger.kernel.org,
        kholk11@gmail.com, gchan9527@gmail.com
References: <179611371702.1830771.5623175931444724109@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179611371702.1830771.5623175931444724109@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _IymeZPs8lCWX-qGtDnr3m6SgDWxihk7
X-Proofpoint-GUID: _IymeZPs8lCWX-qGtDnr3m6SgDWxihk7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXwuq7lQ6ZvILN
 z0FCPBcCIPC9CxQ7snomtofesntH/+abWhZj9c4wiBPY/8x0s599TIQf8mrvl0ff6MJqU2zB+zX
 Jrqr4FNcNcEO9UD/o20WIAr1/kvywxl4i9gVLH3WxJ2xC3b1F6BDOKskLo+cOzTgGTvTRJtu0YZ
 G7h/eeXhp6sNR9v2oSSCnogBFo4JTQ+FirqnKzsJGSkskLnPKn22Ia2UL8JZR0YWU7+RIgZGzte
 0fA7l6e8ARKpH0cedlpnRY52AGplt2HyTfZ0qKLvWX51GEph/dk+z2F2pOHw2SEUQYAvkFonh3g
 wFK3+6/naKgTp7NpJRPpOF3cEEmkYuK0Z8qvJsm9tH0Y8rccLVTO2PpKrqUp5IFRPbQqme98vN5
 qT9BDWQhFdCI/RqGDLj93b2o+gemsybIVwU404iiCuTB68TlFRzx4+2s8SErnYsP3W5xmXOETRz
 sAPTR/fOvhpLPNpBoAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXzt+KGHWXE9Jz
 uStxzdva0J33fv0RZeZT7SkKL75joOKWGY9C0i7jBwTUsi0aoHFbTQmbhEfHBvO0SIF9jD5EF+I
 gEdigrDKZCtRuFgugFbDa2dvrQb0Awo=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ecc43 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bjMA9wLGgdFPu5l22LMA:9 a=QEXdDO2ut3YA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 9:28 AM, Qianhui Xu wrote:
> Hi,
> 
> Context: Lenovo Legion Y700 Gen4 (SM8750) tablet. The display side is already
> upstream (panel-novatek-nt36536.c, compatible csot,pp8807hb1-1); the touch
> controller is a Novatek NT36536 on SPI and it is the last missing piece for
> the tablet under mainline.
> 
> Unlike the parts currently handled by novatek-nvt-ts.c (NT11205, NT36672A),
> this one is a no-flash part: after every power-on/reset the host must
> download the firmware over SPI (the vendor driver loads 4 partitions into
> SRAM and then polls a boot-ready bit). Without that it reports no touch.
> 
> I have a working local driver (926 lines) on 7.3 mainline, and I am reworking
> it the way this family has been accepted so far - by extending
> novatek-nvt-ts.c instead of adding another standalone nt36xxx driver. Four
> patches are ready locally, not posted yet: transport ops, core/i2c split,
> SPI glue (address byte plus one dummy byte, single message) and a binding
> update allowing SPI. What is left is the NT36536 packet format (16-bit
> big-endian coordinates, one byte packet checksum) and the firmware download.
> 
> The question is the firmware, because I would rather ask than write several
> hundred lines that cannot be accepted:
> 
>   (a) firmware-name in DT and the blob in linux-firmware. I checked WHENCE
>       today: linux-firmware currently carries no touchscreen controller
>       firmware at all, so this needs a vendor redistribution grant (the blob
>       ships in Lenovo's factory image).

This is of course the best outcome, but you're unlikely to get that
permission. You're more than welcome to try though.

>   (b) firmware-name in DT only, with the blob supplied by users/distros, as
>       goodix_fwupload.c and apple_z2.c do. Driver fully upstream, the user
>       has to extract one file from the stock image.

This is the realistic outcome

Konrad
