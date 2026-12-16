Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419571;
	b=Li0CIVd8S8A85LUgBEIYQNvtrg0IAGSF2NHqw+baMGkCPDlSE2dFuTgOCYyO9/lsjMUt
	 tF3pTkp657AuvtMqY7jY8y1L/1FzFnzBc9LmAkondFzVMJcNjC4uqA0tA5AuGoBwPsrhV
	 L3YsS0msmWxjh3X1ReGH+PRhx7BzMc0HOfUhbXNGn7Bk35laCPlf5UcI4Be8yx2Rs0Zt9
	 emXRFotGvpYY5JGDSFWXWSa5BnMB75Vn9DJhVwpAbnFWWlEYE5VNKIuFibCFEfrNuEmAG
	 TkBEvGAAI9GP4wwscHcdDrL80tX00bwg7Huac+ycCESb0VoL6vXg7mhGs2UpGvGaxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
	b=UwB0mqniMraAYPA6hJ0a27lgL/pakZdDy0EyOl4+LqtPnjl7MgttlimbXjH0wj/rKVDZ
	 vLvCtBV5nrv4ZE3BYxg2hy7/YZuJRMnVx//MXGhxM1uk6QUwROsnTNGMHWGgB7AR5dJRT
	 ShIOKSaMJLP1QxXXlxtdcE4FeYK8CIdfLHU5Agetgn5YE/FfwK3A294KbIAFnAXZeKVvg
	 lws1AHVYgimcKPNscIA6mSzy5aHhmVM8h1wEEJTX7FPC19PHflU4q6a95TfXMN5ScdaG+
	 ea+f7JmYOOnE7x92WJTyZv4oZ5aU8kL6D0QrCaoAwiXQ4gpjscVjDIATDnjp4Pe/AbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5F7606A327
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7QA1859996
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=; b=H4fOdToUckDXN9PZ
	bk2JJKVLdf8pLjHIWXQXWP/IBJtwwgsEk6gW4MSciMxzZysQ3K4zyMGIa2tCAw6I
	5R34cYvkkUyewpT3sokBp7egQQZTTVfFDSzT0xf1Ito3LENJ/ppcmSXblItYay9h
	MQFyzzqmuwQdGmMHvoch0O65NxinAsdOsbUlSIrZzHbus+C3mC6LunJaq6EPtI0C
	fZ00ejH2jX3/4cawfzF0k9vAI5Uf4LoLlj4jFY01M3Vtj2GKjVLh2jSr+2Eo1lJQ
	xvtN2naidTWOzDR6MkkeZGRvfmHZ2+I8Hs/myfnln2R1l+ixovQoimvvObexbf4c
	zVqQDw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53fj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so2215351cf.3
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 03:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419569; x=1798024369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=dIjmu68ax6fpF1foJVHsZPKVJCibiwI6emxGz++91pSjn+bKdUI1IVAe5UiJ7o5oUj
         /g1C6zqdQclwaGpV37xbA0TMUfnxTEOcTzvNajJbqk6Fu6PqrM0UjClNgTddlt2lyvs/
         qtZQSAlofbZkiATChFoDm1+Eb9XOjdR9tVd7PN1wEYw4nThh2ixcjbCprsSlGmc5ozTq
         AKifs46S565XrueJjLc3zBJGvnRyK0GLOqNbSCDD77ee+rUQOYHIwuYdQcjod0TnjAkI
         V8xHevWV+WlCxl/UUr44foQpBXeMsfX+usZcy7qHzR0K1xvm6Eo0tagd9XmZ1U9ysXvW
         Fdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419569; x=1798024369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=vMYNM4x0vLKVQG955gFDSkU42xJNMl9rYgR5N8LhnVSUt/NZ84FuEqraz5A5rhJoZv
         NjWvyglT0I1bUlRCCkOF+RC2ZBAl0bi1ijidkODdeaLLxabh5FZTgKC3/B0hEKRQcl66
         FBaBZMZmFszuqRf8fByV1lyC2mKj7Mon9YM7o7XuNdSCOHHKc7p53yMUAgqSyaS3jl0L
         xRtN8QNthkamlAnqv9SedgSXkI0KHqWfY0DG2aE4E4lJmsehS8VHdT0GyTcsId209ATk
         jaQKHknPhfCgR5E9pL6f+HD3IDZsnZncUzYFzzU8WTyjm5Dfl8xg1j0O8lW0vfJDUUMJ
         nTYw==
X-Forwarded-Encrypted: i=1; AL+hErFsKFy4FDrfN583WAdKqo0K5KT4ho62TkTHU20gxl2nX1QVQMkzRgmQUbGDbCbcvGs0kwOxxhWGb+i4cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEv/Or/NahxQzKgJhuE3vzFa39aaApSg7uJnvV3C84PazrCemf6
	MS5ykGZ5N6Ke+xJjq/LCxsG/8zhOBrHztHySCw4uFV3MCLOrTC9ndqiVt0/I1BqpCzSgtNj6zyt
	FslreY99Gfr3GsgCZgGO/ZT4kacrQ8e4fMQYO/tYM6LkeWOzxqAO6EK8A/jXtgJjYQg==
X-Gm-Gg: AZFdTZdzwlynI55dUsjPAbr7Vpoag36BNHIwWsKy7YNxfjfWJ8Qj2dILvyZbf3sS0LD
	Li+KZZMY0+IGMvZQpKNh3CKRTyVwIQXSygvJWyzlAphvKIw7ON04pqEpvGhwmDPuEhSnmao87J/
	p+U8lF+NuLhxQudjhZ4sr0jJ0RtYHcG3f+WCDZ0pbG941rA5aH3RVQjTnRAsKCYeSam93eMqgqY
	mTqrTSGJ5Zapu0h0pCvjqfu1CdqrzNKidA+vGQaHA42ZTP5sB89aYfEKHhZMVeGBP8sxdUodqRl
	sErWGNSENo2Z3RWiI5jvtOpO36Yj6XyovcZYhjFPlU5aaCZFIwSje7KuxQZIdM6peCQAVdyTe8N
	ySMAEUZIq5jSIhBcujRC70pFZzo8xCSbuGYpkmajlIbVrsj9UdPyDXSg8CACpenSFpThjpcWWXy
	Fi8yky1Q==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640551cf.3.1797419568636;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640271cf.3.1797419568125;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:47 -0800 (PST)
Message-ID: <001391c7-fa83-42b4-bcda-7ac44a633e61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:46 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 splash region comment
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ApobfAEGi58NEuYqR8rDuRIYUXkWKk5l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX5LKt7HiqtBcj
 g8G3m5daFCo1kUtZYFHG3sJje7nfMGu4NbzVVp38n3hnsakwETTMh/fo2K93fAU8ZIgJ3TOwsvI
 biWyPJnWgxvFDa7vqXSPLF8xnUozlic=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227231 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ScJsT_1EkTnALdG0PkQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXyuMTX9uawjpi
 hC4ubQfaVPW82pLOLgQLr/QFqSsZgIb/k5iyUR+Km90n2wU3Z/2av902X5pdCFncIWqpj6jjoLN
 YLn14ij8s2d/kpD/gHlLtyeBV/JR7udzsV5/PnKgDVQmymKHkNU7/H6tl6YDJ5eD5RZ+e6Roic8
 5w4l7gOOW2Lbp5zilUr7UrGMUigSUgPmyLob1/S529gAmTRsC2owobQTlLIr+qh1JDRraXNX/fy
 0aQYVJ+YKZIprylDepDOjjw44fTZZcIe0uySeunjjSFSPYsooNCVkLnDE0pERW5qeAEe2ka/TnY
 TlHdlOolsbkcfE50aKm5SFV9mEvUq3XopwJkWVPwBLJ1vgE9Aw9/agLpWDWPRPo7mjXTvgffBHp
 qCyzc+7Bhvl78s0CG3OHooYoIAlCp09IxthfbNM2znDKLa0aKC8xK44juRkfJrf97qxneiGQVEE
 2ZJTy6RCEJFU37OaLtg==
X-Proofpoint-ORIG-GUID: ApobfAEGi58NEuYqR8rDuRIYUXkWKk5l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Drop a comment that asks for the splash memory region to be named
> "splash_region", which its node name is not and does not need to be.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
