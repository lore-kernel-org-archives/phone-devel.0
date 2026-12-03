Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304863;
	b=mJm0Z/UKpYZozJys5QTdrNrAN1gPGOBfhbfRQ4sJ7mJXZxpTcofT/6pnbRPIQfX7fKJn
	 CIFyLHoOrSQiDXqVWMObC4VjJHXgiO8Dtem3FOy/YyPH1TKJdzgGZpaA64+3/tN5NaPd3
	 avTi9r60GJ9fyolIw8vy7qyO2/cUh8zF2k6oRxwbXkP9ZQQAq66tdFxYv14fL/93GuzV/
	 hETVJfEcZ3t6g1b7bfkImjwFiYw5h3wrPer3bYbRaE6yZ7WwWpm7ZKmsxHAQHBG9hS2cD
	 y39LDyibVotBkwy/09UBn3M6KGZa/3usmXT/6pbxzdRFO64pGFguA9fhpZrmDwlAvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
	b=kpt5oXL4AKbdP4LMh4fLNDOEc4N4i7gmoHvRsmROuN8RzyFVL4/Iih8nqO1SicIdSyx/
	 d7M5hX8KzGRfN8A38D5lcDk8M3DdY/ED7xYSvoviyG7R9SWxKY/ouMRWFacEdRA+lW59+
	 SaEPfGzb/Z9Vseh5YEkdhLLRj1uGiqGezW66SFFKMQItmEhWxmRRAKtP82VsxuppNXsc+
	 QeaFs2FsMRpFB076Sany2kj7fI/GGKm6ZWAnIFaQTrhzFwuqJFe4SCf/YdHpysLVSTOgi
	 ArImR8gBNyaj+Uo3QR1cSzMvnJr2crxAdSdn9Vhg+y5Omkk6SjSUgFddeB9sjMWBeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D24606A322
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGBvx3575414
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=; b=Cz0n2dKb8Epjlw86
	lRgvYhNM5V6Ywt4GV9lGwK8VHIrGWl522z3p4p0FpvC3Mw2h6qxEJ01yGVVlbvvT
	IbXY3sJ3QGoSa9Uvn6dSLlgNYPg2hOi6SVrd5wVez9WOdJg+EBu/t62IrwTQUU8j
	ALMeS3i9ep2V5zvkvtdrOAfDpuKUUNH8KkAqsVJIFz3HSn3+vnll1PXs921OW4Jq
	i0Vy5Hp8gjEleU6IGj7cB8EdTkOztJnTS155EQtBPdT41TM/AcfhmqWl0V6JQtqY
	kx4qWXMKiG5n/keXRP4rkZJ4Z4ElY6XZu23VZJnwaTxfSuAbXhM4P5h1Y9pBrZyD
	JOJ6EA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0b9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:34:21 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so893684e0c.1
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304861; x=1796909661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=ghpgF99uS2W4o43kQI4qyeS7lgan7GbTZEKac/7AFlKhQFS+OGw1lIeMKJM+drFN1M
         216gVPNVlNFpscCs3N1epIaGJIXgVB63PtQZmd7lSsP+TH6fAoZMOocCW2mOpKpGA9sq
         GW2FCA68dtKntc3uZC8K2UDOPfsQlCynCMY8cNFvssCjjaqwBBGM27EIfFMgzyUcxWrm
         eX5P4UZKqGDpSQYaFAgpn5T+gwsOsRZD39pUJ1JbRAgU4w41cSHaLvzBkduLVICCOzxz
         I75jMt/OKwVIkr0ux5QeAo6hxb8zKarzSM1+O0X7J/tRYDnt7qq6bhanN3A7QoE4zNs4
         ZnNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304861; x=1796909661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=xXvxTCL+0rksR6JFpM0hxixZGgi0JHbimx9vnGGg/gLyPEkYvewdnHlDKVT/a5G7va
         pV0a9KP4YsRnj+qPggGwRh7YgyT4QPO9Oq0PfFxZF4QNtiQyLYjjcocPQTuCH2OTgjWn
         AMCq+vSWY96NEfMl98mstfhoGuwHuVm5lV6D0jWmdyEp4fcWksbrkE6l+D5gWlXDE9/B
         BlRdbC6VT/WjYGhiy9NfkeExL+KrLn91DClnvLd5diIWK9kwJhWQzzSNor9pFT2JSA/8
         HxSjqGmECPHItjeABS5GU98Uw07aXvQbQmppX8d94envpX/FS7wdLDbXnbfT44muZfah
         eOYQ==
X-Forwarded-Encrypted: i=1; AL+hErEjCPzY4ZX6cl2uV8+2srlIPLpDiJ7FcV2xs2b3/aPsd3Tbk+uGClAs9n+gQwiTWsTn0BdOr1z4fhY0Zg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+03sYYD3xzxBnAUKD9LMWnjH34fZJczB4AxQAfMmUG46A8JqxC
	/GFakWoMFA4Q6fBre/oOLCXlmeGxuuFqNs+k+vrClEIiiy9GCMmedn8mZeCDpWnMLQjJnIrEm9z
	/pexuODhgIaWTQx1ijSal9FtaeYHIZT7C6euYItyr7E0qRd2/TXGkbAJQ7mc/ruyF4A==
X-Gm-Gg: AZFdTZcy2x/ncLca4QXM3q2oODWYZiqd2e5bDPJMOzgyIVBOGshvnd/7mx9T9dXb0Uk
	MHfTFXEF1U0qUtYhLGJ+WUDhS5eDsWPFjeveb5sb5imsdqHEfnvU7InrARCyJTk28ypgkuIiUtQ
	JAub8a7kls10NT+TVjv+Tw482C5jcOQpVUEoZd++BQyV/jv0CFL9hOI+mASAR/Gus/PiQ0r/cLd
	kS/d8Inag/ZPiaovpUKYVIPWSp8oMeNZ7MkdHwKuQQogW+pbgIvd+Yd4b+ow1qzQ1y6yWModa53
	qgjRVzRjlOhso0dZo7nx2rIODgAo2Vb9clg2dv9tKE+3hTV+aMpGPG6Wt9dta3/xtPn/K6CGf8p
	bGYhti3U0GJ5PVHLb1pEe5UgEximYCie6IJxJLmupkL4UCgB0bM/+CFSqtIQTklx7XN8W5g==
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854562e0c.5.1796304860932;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854535e0c.5.1796304860386;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1466751666b.8.2026.12.03.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:19 -0800 (PST)
Message-ID: <0cd78822-ff7c-4e87-8c30-aa7cccb97f82@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:17 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm6150l: add LCDB regulators
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzCPY+7Z9Z0Jy
 mKP5Hao/1kAaOV7kQfl6F8re2oZiS66mpafV1w53Q4VMPWK/c0Kyk/D4FP2N7FNeWSIYXOX8wt8
 6vgNtIhFLD7G1M/KRmNDPk490qURnrE=
X-Proofpoint-ORIG-GUID: UxdQZLQO3GQvCw8D0QZqnZgcHNhCk1Ig
X-Proofpoint-GUID: UxdQZLQO3GQvCw8D0QZqnZgcHNhCk1Ig
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b116fdd cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=nQxHGQTa9ctLxP4efbIA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXxIr6PrYPK47j
 ehz7lvOqLnzawCwxOa0N48SueTGXop4n7skQP04oOxPRL/T8Z8s6OPgPKHY76Z0eHL5O6p4pESj
 mzWy/UM4bOk7Nl2ad2HXH0dZUzoapHh42x1fw7BPe9h0Z/a6bcfaWxf8+5LObOY8BBLhicNgdid
 KWJFhy33rFSeOhE8Dz1s0DYNNezpxCCM9E63ciT2SIbhg2yQ0ZNDZ5LczmvQTBz5ecRzgkt/MLa
 A9Azc+80IYC4SowjDSvp2i2/ydOAR+R9ZeXUQIE2sMo5Imwqb7OFCQ57prQHeZ48TnNXKM9mHO9
 M2HnR9N7mM7peo7Jt9cgRkr59RWdE8kLaXjJKu1GebIG75/GelAJSZKvtX5J8ItmB18oAiV0NBh
 tRIvnNmGTrbp2JWKE7jZ73DCzd9yEgUFO5jWzlsM6qKFYBIgOgFPEvsUGJoZZv065pHc+DhaXbU
 y3MAhkDvCDDPZyjw12A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Describe the LCDB block providing the LCD bias rails. Leave empty
> regulator nodes, forcing board files to provide correct voltage.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
