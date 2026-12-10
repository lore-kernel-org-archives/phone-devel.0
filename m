Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916817;
	b=ksqjlUqMsB6QXplLPYo2Na/6D7t5eRQzKlecTrpHAhjjvwEA8jvp7v4hP06kcnsQiVyL
	 By6TZ2kWV1OroI+DgQdAmt5CzRKFRAXmAqwkILAS5uKTptOGU6AU//DchKGfJ7lRxk0Kl
	 TfqzL7vNVWL7CoK9AhP9OYKxoLzUPgMv3lnHNhHDthK5BXwsmttYigHAMmGDmY7qIaXxh
	 WfsbUYRm4o8r8fSz8iWU/esF/V5ZLqHlbNL5vnRdQ1oJdd/aG5Ukp+x9jR2R7ZPiRsiV8
	 UV6ZhZTFuhthn9Qx1fs1l4DR17JdAnG3OZIQGd7nWxtsxi598BBzPyUo104YCJCMfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
	b=yHfBWUJfkJ3Inu/po5T7fu5Fj1/NknCJT1ayGO/wbHDaUziGsZ8o0STnCLtcULGmDbMq
	 je8DdXWBzmLNkSERpXCNveHwL1qzg2PSm03o8nHcONH9YTEUtHGk9AXQVrQZ18iZN/NLV
	 fSZqG1ZLd+f7aXUzdRC7bQLLggrO8fNsCKeFZbxPJLVQ68dC7f1auqix/rVQ704rp1ffP
	 6QWSj8qgnFfrWLBcnh+L+416vSNHh9fvohvpG4YU8yj/PxKGr21kAlsLA3ue8wk6FyOy7
	 Jzu6OkxKiFxdmtnoA+SNhLxdldF5y94yxq5P/07vEiFt8/+y0HbMmzcg3pEC0b1kDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F15C606A33C
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F15C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADSU5w3749395
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=; b=gwoFhePS/dMIZP+9
	vPYmmcjxbgcZr3oFCsGur3BWrMy+OHdM7pdqpSAEWuSXagXJPzU19wCpz7FgRfkO
	Fg9lYgWNt9mmbA+xTXbkyoOqmCRcSrE9wQzs7yo2vdpzGAuGxOvqh4ulccow6f7N
	xrl/Ftfq7e23iG9ywgJxDGo3/2cqVww5oO/+MZxLlUpWCyPgEzW81FdfSN8DJMkS
	TJ6weLPlNLAXZU09Fp4gz2johSo7Ppx4ji4wYbTTB+nMUm6T1+R39QO50rLEKXGr
	23yNU9Z0IFtuXbsbJgr70HWr5dBipxStMG0lmM7LCzpp/rJe/iUE2Ze8yDlovSC2
	gwN+aA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphvnp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01884fba1so45483e0c.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916816; x=1797521616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=NImr5r4CagyQF9OTKNVT8REUVgkNjWLbhRe3F0NxWSDUFAXDx8TcafnsuhrKRxNUBt
         avk0dDjF6RYDm8i2GDoysKqbOMN4dUK7H95vL6wPH5E7nJg7k0DkFPAWL7+qPMlPDxY/
         7Y8EiDeDjWfLhWwod13f3VMj1nCPoofecRvtjTQsfl6OQ6SfEuDbXAELi2Q5eKEh16hQ
         u8rSGHY11b9HZkXa4QdbUjehHvsJxQDyEqGJfzRRsKtK+uQEXCN+44Xoo48PawHNaRPF
         zJMDzLN+wdgDMl5e5mYvbwBdbbVHsiycujYEo5Lq2d3+mIi8Zf2w4MOHEC56LW3ci4Ls
         RHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916816; x=1797521616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=KbCAegj3xKo8d+FrqhCSXj6hqrZcLVbXHR9SO+HOsnU4WAEu5VYfOQB72DxcPF726B
         v+2lhATes36XeNm0vo4IouuxdMme3++XUQyEmh2MMM0bh0TJ6gDSsGxaO6G6iCwdU4st
         X1RzdmLLqKzL1Hom+Nl3Y2or9vIi9SABZ/NnMbTrrjRA+/ixajRpQ6c7t+NQgKgz6/l+
         qKS/Glrrw8HQk2tL0H6DF9XnI4nBaRYgA7cOQj270am9edokcesYn/Avuk6o8ISeRiBW
         +RH2LNO42gMBiE2CepzqfwNQwcPScq8S1RG+mtGhUVU4bNvjZ6Ue2t5f2iKliNTNyL7u
         ImLQ==
X-Forwarded-Encrypted: i=1; AL+hErEvaXx8C3sg6JGOrmOgLmzMBUZmH6wgosWG4l9W92RmUFaNe1zUgp/T0BnnP2HVrcjB+pA0n+gLSuOqvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uElP8/TKD8ra8opHFSueVIQjbFXKGkeCOicx6uIn4qxIj2/S80L
	YIsEb22fneFvoLxGpl80wv5KjgEK9noFbeYOPIuPQi4PbeczRKj7Evr2q6KSCvlDJaMVdnRa3t/
	lt3N5IYBXGeh5EpBO6VPyfDdrDNTj8TptM/tEHY8QqFe+Y2kgu/WFeqdRR5BPeK4fUg==
X-Gm-Gg: AZFdTZdc8WLGblRJQrAVGA+822bJoEgziBzwuFkvmvRsOUp+4hlCisYhDkX5wCeE+uz
	/gLleynVXBHsvF+dBxmDv/ZJcL+9rHy6ad1hGdhSyfU5ncW91s6XXLdlzC8OVe/CvKZ0ZZe38cY
	FsuNmDInR8pcH270LEyGWit6Hm8nPAcPoHp/Jv1T5ROunvN0zi9AIEMdF57nMzxgn0+0z2YKOe1
	MY/LD5aUaAwuEUjCuMzYIrAxxuS1u7uSMg9i6uPoyLgN9s0EUNQ/BCmpklmdjXWJDb1csf3HXFd
	5C5Q54snRwm5ehWET5B70ayaNGHW8gkkN4nCMb5QhCZlsDDSDoiygsuYXRg6U8Ujg/gACjkJuwS
	E0vuFqBLf3lsgZ6dX8+G31togiYgDs7gwUmfQMp2EVuxzDBwnIt4Rt1LCWvz3WZVaKx+Xd9E=
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175821e0c.5.1796916815594;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175781e0c.5.1796916815078;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm201182066b.53.2026.12.10.07.33.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <0ab6d8fd-4282-4224-bed2-2b63e3f974ad@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:30 +0100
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
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+0/e1UhqMkWX
 hULd3xpEd3+IsJPrxlVrvmhBWiKuBgTK3UK++tddxXum7EPhp32RJfcP9yw0B7TZeuwrTjLsFJb
 RdK9oD5xlSHNSsNvoIATIfoT9J1ctDL3M2P24zbtKB0ilKUpDJUf2R/8M1lniItRrB/i+NQo3gL
 hLvrhdA8P6gBKkLIEhxgLg6BLo0VNhC55fPvHu8/Fp+ceNKaQiU1Ht1rwMNS3upZf1otkfZ6c0V
 pncEqaIbSQe8w3mayG8kfMU1WcXsxleMdIP+NzYZyQ91cqTiR+gwxNwYZzMhGPsGGaDHHtB7Kcz
 L5U7cGLlR3hjIZzyu3VLtqS8kOaKjpHuaiyYfxVhsFNi9+pv2U34ZoCmKz9fbkDpV3082bbObRj
 6jubHrd5DM9+GRK8DZBL91IPKFf2f1EiFnkvXDuJYwNzRu62+Ce2qiTTLA8E4FgHLuRafX2wX9o
 p2QWEKd+ATF7f0c9MtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2JOjF8MbQGeY
 Uk27M7FSoeedXMy0iC7rG3IoWqqGjls7qhPZAZUpVYh1jFBbCAFpXRTaflz2RCL3NQ1Plbmw71E
 rprpbuq4gkNqu5lcCfr2BDMPwOB4hZY=
X-Proofpoint-ORIG-GUID: XL2Dnqdy_VlVuGmEK0d6iwvOTcHprDes
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac650 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=RgBw9RmQAAAA:8 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=umpqHTVMvhUjaaF0bewA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: XL2Dnqdy_VlVuGmEK0d6iwvOTcHprDes
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> SM7125 uses the same protection domains as SC7180. Add it to the list of
> supported platforms.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
