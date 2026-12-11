Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=vAp/jbLfkvvWFzeGfx/yHtKt634fIY4r6UF5qt/igfCFa72uaOIfT0I2J1me0dzlrDAz
	 WRLkugVcOPk43QFd5SjTehwGbnfyR4h9ri2mUncLYwHFnDWwlxzeXcAW+CeAnAtzOdTwc
	 iq2ChB2taEyE1mN5E32wTzS4KmcmnZriX6/9U3XjYpIGP5Oz3RffUsqXf+xVTH46E5uvG
	 oBbNjFEFuIOCBdS6gvXCjECegav3XOvdzqGz7eqBo4Ej+RUuvZIoLH8Zwlal2rS59dG5L
	 Wf1BNJLcAY/v3AolysqrsBe9ZrPueYoh5MEzONRjOhFbgccgnbN2KEwWh2HM49dLNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
	b=jNS6FLkRthKhiEk5SdAbRtI4ph6Rg6luCodrfuJshFnBWRsJ8u0J9CxH18WoqIBRBzDr
	 65oTBjDMWzJzLaHlkuFDnQGwLkMBzu1N3TfBADSE4DDx2Fp2J7mwz8XfHXWiEaxZ3VIkY
	 xUty9f2PaN+6mUrsPINEhbY1U/8Rump2vBwTRd30URLDHTintXfYpUDTxdCzQ7rc1v82x
	 I1NiBUCMy1EL3RYpi0E0GHCLn6QgrZAM6UBHWRExNZSt81Tf08gsXPkkLL+Np/swdcdYj
	 duok103RLr0482GjkgDEiKB4Z0LcxoIbqPI3PhMBNqhuZiFJrHjiSI14SHOsENY9uSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22DF606A31A
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCqO3115205
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=; b=Vl9N3jwNgVWn+Tup
	eK9Vh+fB+X696Y4pFeA5oEdgXTH+pZI6WpKOlJUs3Nzr+wlrggH+/W3PeOFOYP60
	VMv6WRfEVD707ZKRDfrusPzr7+DgQUJmKk8U2ts9ohRw9XglmdKaU2DDaHM3rOAq
	NuEBtAVxiY4XfKUv8UBIhxpFmHsefb7wct+Zwdw/vIgQrRZtI5o3S0/6j1Okb83L
	uzfnS0tF2Gw+lFl8IthGZEdFu9DvOK6IYjw8at1eSn70Q0sYlrvebrKDzKqFkvln
	RQA9n3D+Ne4HrCwsErG6XpdmV97vcf+Ts2J1pedcA1DpiLjq1WM8WBDkuDrbgx1A
	jBS41A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjq5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so3035421cf.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986776; x=1797591576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=TSiC977tji/S1tlrBrmTwtB1wqNuKy3RQ6inwVMaXPMWAcEZYmH/keQ0XPEZSnABsK
         EgFgVOoj4nYq+2/htZMCKn+DoYI/M6q8eWo6oXttgA3RFf5+aQLgHqtXIV+ok8p5b+nm
         ChVyWig9K+gs51uBENF5BSey7Pd0jvcEEbzLTgtkGwIUqlIGjJx6+gAPMzucY9+8p+bB
         VEsgPP0TJ8HCnNVO5lYUfFzEmyflU2ZykGf9XzbQytz2fHJuPCq8S0mBgqv1MKKBriQh
         w7+B8Zn52zxveHSKqmWs2fCEjMk02Mfo6cleDXZLVtPWlv26MW30gH+fb1eJE28tiqO9
         RxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986776; x=1797591576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=yi+khdg9CqH+CzB2IpSDt/fnTKqxUcCw+H4TSh6hBHLQR4UaLSwknM1jqJ1T8i1VY5
         wQO5eqFUr7I3iixEVGja8CRAgdLWKNtOt56xWMplf1NkbhB+hpm61H5QfR1tHvXjRof/
         2EbqTltioiIVLocbC5GgimwQZTpN9+qEvzklPyts0CgvxJkBOTcF4v5w/Dg8/6poWpqA
         JC6TSUUWs8y/Oam7BXPEEDLbDmflAdHuQrZR2/jkDECpyfSm/WH6WwobU5v2TLBDcHea
         I3BC4h3AZuQnSzUrPobBdJ94s4iQeL0R02IPzMjxWnguHNAcPpSEGsJ2rJWtpRewDf+H
         v8wA==
X-Forwarded-Encrypted: i=1; AL+hErE/O2tE0WON1CMjcwYYDbN+r9a3NxoqQRj3n5fF2rnmutmAm4M6cTWjiayH2LkkfHYNDfgkyHO7GdRCPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PWP9337fDjkQNWnrdxPKIVm5rAumOBXVqtmpxbHntCPR9PgWZ
	PL2WuVN5btkeBAY5AvwmL9KqwkICnwSFOoDWmL1LUUAurl3X8iPtqBNHTO56W53Cyd6IctD1rcC
	Pa8OKbRZtmnbFI9FPl+PStAZRQZY3GbqZBca+g5En4SqFBiXcqhEZJ0RqvKzphLGeEQ==
X-Gm-Gg: AZFdTZdCLZHJ1wWlT9y6r3EwI+eHyfYhTDlPNMDqXAiSOHqY80MdltOIdNt38CBSwOL
	DVzn2tQWUssrekm9OD8WF+V3dDIU5ZL3ynU66C+kW2DUKgZdSKjydUI63ahcfVqK7UB1gEIA3Wz
	jrWW/Cfnvl11pjOhXRvnAMDRk8zmVlp8tubmvHmncAdXUnSuqUkiNNbtRqXJBB/s3ZJxbIoMagg
	YbCB81BWV9EwAkZNQdqN12QBi1Ozd5cHpUwTipErGEf7EIrPFBW4b2WJFPwvnSGOJXpgHxqxuNK
	UFxJ4RU8Z4GTBcc1qNGavwtj2xMl1RhtoFfjv54KDOwKYUHR0sqnI6ojuDvd16uFMDLs3/wG35J
	AEdbdguUc5IdcbFIDpjWFGrvbyiH6yyZm8G+rcf0twq8SkqrmiZz6Mah42uj55gji1wuNvTw=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673321cf.1.1796986775871;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673061cf.1.1796986775288;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm70343166b.26.2026.12.11.02.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
Message-ID: <d4f22ef9-5f52-4ecc-a20a-38408895cc59@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:32 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010
 LDO6 from BOB1
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxSuzEAgr4mGI
 C9JNNiEM0p3puDpPgCIKpb059gkgbzEfeH+MHipprt3Iu1rJW7WEp79gdtlJ8ocBtiQ/ijeeKg7
 FssXMtjVKc6vPLG7CkQv2NTfd++Z6JldFNivpDgsRJ5WDxXiAVOiMxIDwh/qtGI4hn3ey72m+BI
 oh4hy094L80t6ORUCOOxdp4o/AlQIo6SvbDB2B1cXRbIDVDksWw2z/esgGax8lx43fPsGtjQpoI
 0C5AirKEIA9Gs+F0pdKH8bB/5NsvKkpShsjmvvAE3FEbYVl4T+APBoa+2EPuJwiYiT6d5WDhKxi
 MkobUqMejZGQ2Lpo9pIogMAXKmKpGfZ6gGrJHXhxh9tIF9uywIkIzoQZBSbkJrP4qquQHlf3SwD
 GV6NzS6VfLvhEtMFC5hov8RiqECAWGuMkYZit6fSDK0RPy0VU3oYzOMsTBKm69CCLnc0d02lFZ9
 sGG5/2tAOOASztMGIwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0UDg44lGgxc8
 GoFmimBZ8MNo4geX6wbo2riKC1PpD0A4HP09ZybFWZDh30lLQ11kJHXxLUyfDEtPqa/VtCBYZ0l
 twUCekJPpH0nFdt16eAorhM0/tv52J4=
X-Proofpoint-ORIG-GUID: GWAslekurFCtvyUt2iRm1giaYM38KkqE
X-Proofpoint-GUID: GWAslekurFCtvyUt2iRm1giaYM38KkqE
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd798 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YRXPKOlQMCt6I_PfEFYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
> its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
> it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
> from BOB1 (and of one at 1.8 V from S6G). Do the same.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
