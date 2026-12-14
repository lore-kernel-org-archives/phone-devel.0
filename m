Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251984;
	b=3lgdMQD6chZFcK2ZDByBWRa1VztlBOrB+mpfWj3IGzh/CPyAuRytzqAGRj5ObBIXRZXz
	 jRWfFvRCoTvMowu7+x+SH3oXW/B4OGflc9RfvNaPEShRQC8OHGCFokZZ2tEOElyejFjBa
	 qCX4K6AdLCD5/oNyRDxh/JOQZt9qfBw2qxy8tg97X6G6/R/MukfgIDVplv48RknMO617y
	 yxKw/w/YWe0lBGKtwZppXz4Y1pxS3EVJhHK3EdwB7XYejOtrrwtZ7dZ2KZCkNx8xknwnO
	 Z6xhAjKab81S1nxneTpxpxeK6vT0bGI3CwAqCCttbHAy8nIUTDaQ/jI6VRmH7fSdW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
	b=pp4h/VXJv+5K/uHPuYSraXKbafxpjCSuRFyAn+k76+tUIRnfClu7Ol6pA7UIuEeBsWsi
	 Bra0a2nxlY3hxxPSL/iYpDA8VAeHjxF2+RAaNolc5HGhk9QQyoj4QipIOJ8ogeBEYGN8e
	 F/RvwOrmEUcMYQl6FUOOFfcAGQxSkFrCKRQ79Rrt5CHfuiZWZB0EpgWqTyezsB4jyOUVT
	 rF1exFdT9nt+YPmOIbRPOg5eJSiELRofFBAqWjtkoX6k+vwk0LgJ0dqH/7MS5AvfjoNVo
	 CS+NMkycwwCzee6pN4K/GX2u6q3HJBtEL+SSfLvrgChH6Wyi3kW6dEx6L48r7Aq5u8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWWQ1Mwm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FF0606A327
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FF0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWWQ1Mwm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXVt633945
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HQ8hVYykgaga8ZXXlU9wDkkY
	m60qRKw2aqMqikglfRQ=; b=dLYcUUEpEEdeZTJYrvfZ6FR5THAWGox/fpNJBCmP
	dm+s83VTNHX/P02tEGOVMdhf3gZ4bVzRKoPKRLgFAb1oS+kYEkmIQ4JkW2WZd4i5
	wieunJ/H/X4byNXOjXDj99LGCtQMH+cjLdWlFIubIAGd/LjTlV8HSC6R83uQrDSt
	I6g03z6kUjUxHxasmGKhLQRjjjhn0jso7pb2zNxVcjFhE9tUH1hzlf6QhUkJUpNL
	FyVny6jSkGQ7+aeOU7WLwUnE5/DnNckD4A5pMoVlPIOoLi872heCLnKZaiVE5WDE
	aCVmxej0togXXYOyFlmD43vwWfCOw0rom39Ic37evERTtw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj712-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:43 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db39149cc5so573786137.1
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251983; x=1797856783; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=aWWQ1MwmegpOzfnEnDPRUHLgAAUBk1YuD+FS77cihhgQqhLHLposgtzcnrxxfMF2Dr
         nED4nTcH5Jsl4APqaOjQ2X6wW59bMjHDAfmU8JxN09SvNDHwoAghME2O2d8een6Cz5zT
         xcDQzI+6rYfSl9YUxJ8epoh7GhDtKybGkA7SyYBxq2WF7ibbxJ9XxsrelmNqBBnd4230
         7XyCx4UVvtsj6RHOLOkdnttS/NvIuJjVS1D5V7K4Y9eSenq00a13AkT/GU1XlMd5UASX
         rcPrI6ghmITR7HOcSi2o9d06ObX+0tROQMJOaE7oVbhFjUEQ6XEKwnYaVD+4+YWo+8Fr
         1Vzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251983; x=1797856783;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=IjAeZYVUD0c0P9/+/r0UAXSStaHjBcid4vjZY/FSYbUuzK/acH4RzTMnqTRY4W2N2g
         EoiadgYs8SINd1LG3AqdzA5K56qcvdJhyPdtcfUgzmkYWEhMroprU6XQbJo9ytCWcFx0
         JSwHRGBU8paZUla3cJif30iiELmoJZXDRoHxQDTfpDPgMZS4T+cNmMTnmJeyA1X21sN9
         cY/wwGnGo3jnPpjqBcJ1Lju+eCKGMATHxsmZI6E3t906udjlNGYECjO2mN9cg+jj/Qu1
         URO0BjEwRmsdjI1N3rggaIfFJqXtyDhc+zPpYezVss/dD9yt5F9hT/J6rIaL9+x4p8gs
         diGQ==
X-Forwarded-Encrypted: i=1; AL+hErG+cgjt62cDseNY9tQKQBUJWlBGgHXlvQQXFG+LRs4A/chh1mBPXV35csKBqO0kiHqDmwLxPenZdwLv7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1/lN63B8NUAL7gJUZiHwf6einhZhZu7FPu0zQ9R1Y+sCPL+Jv
	jvMpCjTa0e/X6F2l7+DDRAi9GLExjAu7L5ZqtOM4wckh6xoFackzYPNrVZx8Dt4PVLub+OAgIDJ
	z3vaDBgExu7yHtQziZthQjzS1pwef1xe/n0MvacKQUP0+IPyDPb/VNBmSfUpHE3Srsw==
X-Gm-Gg: AZFdTZfz5o/BRalxJ3E4e/0G10rrvCljRUuou1d7UcFNYLF0Sb9NfoB2F5OnbdDIZIi
	hDCDEzIEjEkG9aUhcffZNRXEDJuz7NAxWOvNWAZtXWpluA1RiaXJ4oY1vpLHA52V+wLQ6wrjAzT
	4HmeRU3ZOGH3QR2xrq+jr4LJimgzpnnIDEeIEz1vF32ExGmvUyjCmoiPeM6kC11WWvLKBOJU0La
	Dp1iSldsOAeCtwrLfYUQYjS9UX0glNDQeInj4FjKpvMHgJFMZrT0XjuiagUNKCM17Zvd+SUFGll
	AClDHXC+ymu38puWbZndj3Hs8HXiJVFXbGBieCXeLdgcRzYTI0N5HVge1UWwxOuAG/rckqlwp73
	L3XbD+aJZwzyXNGbVl78zOQxmoG/m8JwE9F09zohXJI0wIlbYyM3qhCumbz1UnXPzqRLKqtPy
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419531137.35.1797251982413;
        Mon, 14 Dec 2026 04:39:42 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419516137.35.1797251981656;
        Mon, 14 Dec 2026 04:39:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261695sm9967638f8f.48.2026.12.14.04.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:39:40 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:39 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
Message-ID: <o7iilvg5zy5bqvzps6cuv5qlx4mhoyfzas2bw2vdgs6svdpwsd@xdtew35rrq6k>
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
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
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX0f2cAK7PXD0D
 CHiUn7tnrLT3tUu60VeSoMdQOyFJtOMSHsxiTmHSBX48KCdnSb7V0b8V3jzLnS0V2zmhX/JdAP5
 GIUwneVlJwSRLXB8Ae32moBxwCUQMas=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4CrC7L+0ypGU
 Szk2MZUWbl0CD1d+H8PJIOL+VMbvZu2rhyuWy4pMLassY4IwAwaFpjUDNGaKet6Crc6r36tapil
 S9a0UEA0oFRKWgSEiyI2Ij0upmHyBZlPRnAgptnXSNuwuD5kOKO8EFEtzIpvX6aDl+6HjpUb2DO
 tAwkEuNSUR2GawRV9TSVJJz5KsIDT0WJ7tOy4qPpCf6FnjSNCHstZNjsMWAoZD4ElZz68oLG4qH
 cGbieo4kUc3V6wdjxIm4ACIhQH9CWF1P0Q7QFVH1MQHVOdItlGvV/bj3AOaBRlVyc1N3KXTFKr5
 qCXa5eO3nfDah1A25Vl5Y8h88PuQzwGsE3jUCfmBzVAG63rggvLHtYpcayepG09f4hWdJOV17vy
 z8P2240KOecwVaGatxkubmOdAq9kC3qrp5cjwX1YVtZt2WRE873RkuSRkDEh0XR1GZaXcKCcDt3
 qShBNzCLZ+mDVwxrT0A==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe38f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: UV0hyoRMUC6lttAx9Vyybpp1zSGPMiap
X-Proofpoint-GUID: UV0hyoRMUC6lttAx9Vyybpp1zSGPMiap
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 21:36:52, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
