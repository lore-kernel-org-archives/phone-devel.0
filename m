Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827811;
	b=vzsxpEIWEGSWvlOPVwpfaw3MATkBJGIt7KWoOcwt02ZpFTQrbgVFtud+JUSMOJsF6HVl
	 mDyRKR4ba86SEZbol2GYi+8g+d14D3AoqzzyaJc+64bO5LLiP1HkhYj4lE2nJEBvNmMh/
	 kc5Tu/D6aHtwd/Mv14w/NfOeukjdM84KAun5J3E6MQQgALAkeg8Jk0uy3dULha1H2aZ9A
	 TBOWcGcnj+p+M46FE7X2UL0nuphmI/WrJusoD7uJzvrLuigiDfP4uAb4ZAWD6BdJu6cVs
	 tbqXVQeG2fEjyaPQShcVP5JnWEzMtjEKL01l2SIDbtTEMOagXCRExCHab9S7asHsU4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
	b=WR7d1ZCgonjrISabtD8mmTUXIRb8s/i7UCc1ayq7/GlapLf8FZbJQpNGPxi5tK+QPG+H
	 2aGrAGrptCGwZ/KTvQqOB5LLNSbshqTziXf+i6XI8TbdbopfjiL3NbWzROjEsFQeO/PRS
	 HNf3wkRhvhFbO5BXv33XTze9rz5lYGBwI0yOwBMYVUoayRFD+rMerf9/0ULiiAHYr0zBO
	 1/wzVwFuLBm4SSPsikI6DoUlX6jXsbos3jxyGyiRWKFTzESOefG7YHzN8x86cKxX5tfw9
	 NJps4f8yt/hT5rL2bwXshufsTwCt/9zUTrYVsW0TPq0iFaHJASidCx+2+qtezbjxZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581D0606A330
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIB1Y931598
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 14:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=; b=KXNpUG1tA66FflJu
	zQF3WyX1XalVVSQu3+VS05MxkM5yAaExi8zY2+63RGi0OxV57gy9wr/dS657AzTv
	WEXaecu4gHJXaGtjulxRriglpsUlJxph4Q8m6fw/V/TcUIiPWOAUO6svuLp7MYZj
	wzHWszloNKmeg7AQkqxa/XPwLshm99OHUiypu1EA3JU9P/ZKF9scgqPn9OaCY8QN
	H7RJpMF7YvKgvGGjpfSgy1CYaUVEYbawqBIRVq0RS0CQGjmu5NRTrpmys9LwsZ07
	Cl8RgghXHHXlFRPzKbFsM6F9snFwLh6LMR19YVd3A75xA9/ED3icKc9YY8LmiZJb
	ddFvtw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr852a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:50:09 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so10687241.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827809; x=1797432609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=XiWVBgiCJ86gxtzobhXLMO5g0NC0vdXNZGJOkX5p1/fe4/qk4xKA5cRQeyKbYnbDXr
         0ENdipqCDXbd2vdxM5Nqf4+a6UnfYpbuPl1kDKDSjt+YxczwNAh/zGu2SnQzmViSZakM
         4ZXydmL8MXA1wf66/ZDM3u2VXXnxC/QSqmf7TenDKsjYhC3kEoqSgi8r87oieOXCMqMn
         bfru7gk4ZzqfEsCSDVKj7cFK2orrOtcFWHz5l/21VPLGCfvlNon3vJitQ2s19BwRPIdD
         z2IS4oVRSdRwGiKoPi3P5L2w3km7cQDTyU/uEW3DMApN57kdiaOZ5MrAuUv0FB3uc0f/
         RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827809; x=1797432609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=PjhYgVhW8foD7Olj+R3vF00WAGuL1eJ6UEpLQRXskdfGee5TKr0QM+v1KrLEJbcivL
         fzdGrxbOZasUNwKIsVfNvwVE0bcjvb24Hp6Ca+hRTIbBGeDBw6ocWHfrFuDfdg935e7H
         rzpB3oUmXFkPTUjgNm9kznHihXrprrDdshfNvzIg+vFWsFKcE8f1EbaODDiO6bORISLN
         KLdnBcs4BD1uT2zgpJvG+SolQlGqwg4VlhwCiyVoeojbCM29IaLzVCLNevJcGgzSzEEP
         ZfgBcFu4SNXNr8hGJ72RrQw7JNiHIB4jM0oJfyi+e4HKk6/E655mW0K4vGT6Qz08hB6Q
         SSfA==
X-Forwarded-Encrypted: i=1; AL+hErH7oOrX3NAhO44n93fZvdPD7OEf/v7tZmljO2+VaEgp0bgF2bQTOvB+KeZK1TkS+CwnWqAqg98mCDuqiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwgVERwMbBV62F/0oaqmv8vvS4rE+NyRbHtLcvnB6MjUfvZFX0
	hLCC3JJ9kGbkvHCeZiN/eTcT726xwoffNfLogaxy+FnfDvEtcHcsbdSq8wlw58AU3Qrpjcajr4I
	1bGlgudEy6mPIyfUXPWmFFz2fSiGGk4o+BwmO+SK8TiY8aa4DS7hshwr6+f42NdbB7g==
X-Gm-Gg: AZFdTZcwVTZFf4L3glGSvkWSb0uFtC022w/5rCpDlfXoBMmQMk/k9Pzydpy8Jp7ca5e
	aAqBmWLu23OuZPDT9L5Igg5eFloJ3W9aVXiaxDhFZRPfIjxFURyZuSod26akYqqjV6lCgRCqUVV
	RxPR4sIFXIDvBpmw93R64IDQ7pMxMHPHucy1M2MPuw24kxmZxzOqUBheg3poupuYnfFFx/KBMWj
	P6Xc/4RVJT2OjjSAYf1P2r5R5y3FnVx5mXJabEUvU0Ujl7LAG0bijF/Vtpfqc6IDZOqz4uFJmIp
	W9/vytz9DdzmF4pTWNvcbXPL7MrdsDo7SI1Kat423tSuAkkwbsEzg20LcA/agp0/agc0SQyucJA
	IzY+RP6VdyFH1S9VGf0Ui42WIjnVYr9O87lCTXAZzpz3NSDZz90BvLVGxEkkY48uu6w5PUA==
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008525137.2.1796827808693;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008513137.2.1796827808202;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:50:07 -0800 (PST)
Message-ID: <9af93868-d232-40a6-b5e7-b98cbd53ac25@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:50:05 +0100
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
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WkGRLkQY2AVjFjs_Sh-Xpkxynzj3FiX8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX7D+xRl+/ng4d
 bqUO83skDEP30IczqmSUp6cy6qt4ad+4AwlBKcFVMFi/4PyS96W+ZFDTH902IGhHsr0MhYaMURR
 M56hQBXYmsrAS39NRdZPMUeEaUj5Up0=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b196aa1 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8 a=EUspDBNiAAAA:8
 a=RDJzJV41rLCqGB0F5dMA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
X-Proofpoint-GUID: WkGRLkQY2AVjFjs_Sh-Xpkxynzj3FiX8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX1LKnSP9Ph98/
 bDrNa9Jm3Hon4zbLBbKI8BIIuQqerjehEtMPbMs/CAmhmHTzzIW42a3W+pOzXDyB6LlVIDPL4q0
 6xO3wRhiJTbv5qSsmc45So2yCFCJKhNqjRPtvZCKJeGDk9XSBWVuadBuViLHD9YFTZZST7k6NT5
 Mwy7Ly1ojHg8RI120qxyUEcTSJdMJ8yiaNMsN9DF67095vBKAUUVz/qcAbksHpks8RIfqZ/gwas
 gsnOMohAhRFr2VocrUDBt0ScuviBbazSl9P2HF5iZydcUV5vlhyUUKfzvsxKxa7Qdcu0LCNmRvL
 oVwg66Cr+l0S5JZsF6IhTMo6bHdQ6tDClBpYsoVUrCKJhd/BjNPBzl0G8GNFuwme2s/YqaMR05O
 Jd/GXAnxQcvFv0xDDvhSnVwnQt/tGvQOXxdkEzgYWODq/8OTIz3gqsHXjiPUfFWPmNijOqE1C97
 hq8IvpjRrh/gl/FejyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> This file contains common properties shared by all OnePlus devices using
> the Qualcomm sm8250 chipset.
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
