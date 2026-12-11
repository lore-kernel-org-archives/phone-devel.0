Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994436;
	b=EC1cN8sTeBPmwpMGRUf61JDC2CSNpbHB8QLaA2OWmcsc+1oUTPILBTSie693hxfZ9/8s
	 DIFr4FjVrPeIt00TOWpSX66KrqptLO17I5OaTfMVGcETxAVqP7NEmCL+D68Jpr27zdz7m
	 VCxNwUu75s1iYKaf40+FOsq7HZowEVeXL/8sro79mnKbVB1UIkSNIZYh74QIJLLwr0lU9
	 LdLMzqztUg0rjDpfsRYmR/oseX1J2hVpr7A5DyLHasPd3J704+1dZV3yjGYn3PJFsFWpf
	 aVXwjKS5DzZcGq2gtv0WXYOmoSdFFmWxqAwIEXje1+tbeMVm9QRnNewz4+PDoi30lXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
	b=dsDvkAJO2BT3EKwu2+w7e1E8NleXFD+Hi/cPpjbxuKB2ArWNqsrKXMZvV9l7moE9tWYb
	 Iz6RNaR23CIua6OdBhhaOvVMEwd4yYyMtVkJlZN3I01wKVq72RMTBjZUHDJExPoSyDPqb
	 EJYu5sB0WirEJGWG2B9SbGBNa/wt5H25ljVQY9k0mwle+Bys4MeLMTNBnStdIfIfAjPXP
	 o3UhLVJmeS127WGzksMOKBuODybMmDsSV7BGr/2qbzhspLNiLR9D8ChidCgqtZRZ90vUf
	 15f1gHeceT5iMQaMDT+h2eGaLGH6Za8rFMdTjL/jobnZ4bdI9AOkpZSddQt21m+hC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E84606A327
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E84606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prqo904784
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=F6hDFg8zkKA8jaqCtsDpBjrs
	s7eOUFCyATj7mFvwTD0=; b=LW9LXcmSnf7x+R9nHzh1/L6Fp5oNiSAPj9t01Yb9
	A78wcnziVgGBIy0uDGIKEXsUhMk7+xgwzqunImBRyb7gl3HYEbNwRg7VhPXPckYz
	b7AxExkBGstb3Lt6rwimRU5q+cY3pCHuBhnHsyAZ6Oqu0m6gjG/OsKz9KtT0LIFR
	+5WecSos4mqowqyQM1pLddXATLZrryyWFEyokwv1KOMLik8BrMpQlryM2VD98BDi
	a2lftLseIbT5244+q/rOWNHF1OIRA6MYzMe+/wYRuLvV21nhC48TxxweRT3Rt41Z
	5bTHbOxhGCDFoKIH40dw8Z2uwIzoJdp2LBfrGjJf/snZog==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpag5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99076c676cbso92638241.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994434; x=1797599234; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=D4mPD4rnf0zNgWc4H8cpTbRcKtidLrfibVhgiJKYdU9fLXPAKjzwNCu97KL8uV9q8A
         ClYhgb2qagLSR5cJesOtGLTsL+Aa3cy4CYh6i689f0UAQ8ufPMNPTPN6VTELg6QBJpGS
         C8jjBiNXcVpxigbNlr9msJOk6zbwLgOK+spYYSygHLbYb4/+kNLMniyUbkYVosP8xnSq
         eD+oQVQ7boKRtcfsb6wh+pUTBFdo9o8+4aPwkFmQnbLduXDwwlyYgcn/NKCayeFvtBbw
         FKTDSOhhrXpmuuEWIzmAJ9W1t4YSni+ufwvM+zgHvtVkDGNxiJtF9mhMc2IsFp1hTOIj
         tyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994434; x=1797599234;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=mXmI3G60ZkYL6YY+c3UQr6BqIr2/tzvw2XxSs+0RlJxZgyAjabs3cibS2lpIa7GWjo
         mox170o3LCduut8Pdg/CPd5CmfvdscPm023ydEZ5/GqNFnddENYSLut1ydffYgsjsVIt
         +ulFENnxDg3llJb4EqfSQu8BS5DXOh/MQxHa8FIXCtIgS5VcRDcAyMamzp4QPxRtYF4l
         3JA2re2LXDd4EzQyEP636ecVSm30DwK6GB3ctUhnyLrsVKJuHiVC6H8HxyPcf0LVrTcz
         FeCDZHjl8sL0vjaMajMoeixiSNzx8Ga6AQ09LOHqNjS5BRF0CXr8gWHYDzi4JprE4Ofs
         I4IA==
X-Forwarded-Encrypted: i=1; AL+hErEllh5oPZODx0BrxflMGT30ySDG/RjZLenciC2gXoTLPi81N9SUHsoLlwQ1erv0EDRXkIuWJRWdZRXdAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHupt2yxu/YZffCgBVH7i3cskFMDZsmhnyuHXLw/JnD4oBoZUKw
	lrucNsJsaVSYs71Xu1IMvx9fA/te47P/BSL5ap/UY/6eDkrqGqjQI6qs2qvdGekX1v0nB8/jM/L
	mjPs3E1F5rj204/rzRFlECl94YPKYXYlXunCE12HkAHUUu7h+PwHLsoaR9V4k3Yd4Mw==
X-Gm-Gg: AZFdTZcHJfRAuk6fd3OBodPWY9pAOB4kNdILw8SPxrCKPa728DEW1icoxI7BJS2et/g
	E0HbL+1VsSKPzFCnHumI/UKrP5r+zkXPnjX7ugzGr0DbQaLEzVCO9WXp/8CIirOBMNK0Ek7m8xQ
	uEicd6Rjzh7BeCVFH0qwYxD4q3scl0G6NG71baSfuO9nUHv7EmpCoSTCd57ekZE2alsDmXeUvnc
	Ty2T+r34ayXAb8dgunw1XZ1KgKsAx56Pa1tmF9vAHN9H+F3RDmWm+BPgdHeuYk3PcDCprpHL1X/
	S1ALyDl4Iwdcl3ZHHefhysDzYLI6YAGr4uYiidcVeBTI2v9HWBLLqbza/mzuhmVBm1FMDcOrYbx
	+l7+5bE+FHUu14+lF3DJYmO7/JkblXITF9bXFVU616mEDp5LTcV3yZKpEOB/uC9bR4SSHgzXy0Q
	==
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096102137.11.1796994433738;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096065137.11.1796994433139;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm54708735e9.9.2026.12.11.05.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:12 -0800 (PST)
Date: Fri, 11 Dec 2026 15:07:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
Message-ID: <mb2qmtjszkr6th2jbmpqxuvim3axrbgxnoyi5we2zo7qgawnl6@ass2qu4tlsxo>
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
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
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX4za6rnKRnIcO
 0jtCNBAY86jA9pQnRfxR0E4pOmyAtIZR24DqGd7jvW2u8HcCB334NPUdCyOyzFZb3ktfFKoPMMB
 RU5qcuDuq4VchJetbclJRNt2po/cPpw=
X-Proofpoint-GUID: SmH6x8O6sFwHfFh8_ybJPcviLvI3w4wl
X-Proofpoint-ORIG-GUID: SmH6x8O6sFwHfFh8_ybJPcviLvI3w4wl
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf582 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=CjuIK1q_8ugA:10
 a=AYr37p2UDEkA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXyW6z4TORu36o
 uwimA6U8Rag32t50WcwTRJduIKgb1BsAGH2VA0deD+tv+XKGF1QBrkGVjE7ie7wKzvfxh0wT/qF
 PVT1KzD1B3mD3KSDJG1LJ7qFQPGY1S0Qs5ob1eQjrjcbWynrkPaW1A2Lfj5z2szScTmW2kEUlgP
 DU2L3Cd13JDIPU0GvKku0y44QGuX2MfspLAWE4g5yULUtXRM4lzDzkoo3HioQd599q04ndTZA4w
 SJQh01fFfxE7VRLeOCxb9O/U9uUHwzLJzr9zGmRTpxxLyUgXQciJnrqq2qBZy47V13w3jMcfstG
 7/n72KREVDKxvBywu2OkvgHU4/N/S01j0csR3IUOAAZHhYbiYY5dwodgqeFSyrzdqOi/EcZHdvE
 wEfSI10LtZ2DUpKtrNMDv8YIsstJzVh0dbD22Ea27StJZBh/Kg86yJPwBy2+vzbVL1xL5An9KtT
 lh5g8aTM/1UuTXeSpRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-11 10:02:15, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
