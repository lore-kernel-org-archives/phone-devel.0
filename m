Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803675;
	b=cuooetleIG+38lDAZj3OQPuu5CvZCmkftXfFkkOZAl92U0gUsT+BpRPwM7UTLLNg70ni
	 GvzHPm7d/TKMtygw5yP2WqUAvn5coGFsA2nuzJBWmF97EHCozthK5iXJerXL6Wbn6UJb2
	 9hwnOMv1g27lbW1t9LofNAOJi8S0o/D92A+fb7B0OqhkrVxyhvoHby5ObyvBFMclhCnJ5
	 JWwStvKLf6ZvjvJV4BfgdPDH6z7JjNXDMfUzLYHRqkYCoiGDV5C+gY1vzulWjoax5EWmU
	 EhPLfXWrdDSsx8Z4riUb6Re8TKVf2p3Tc1HyfWCexvRPD60K1bybQLUFN6AZ2tZhWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
	b=EqluTSgqiFTf0EMWGIJcC2JKz4kL2qGqlH6t618o6Rp9/2oS/PtV9NirHShGIpTU8F5Y
	 mwSebx2sOY2FhPFPtW8hRo1dwmNrS2Kvi1GgCzitqUwBHQEN6ysYoGlxbt5510k7EVP6K
	 0+U1WhfpkClPKSmftNLMaHtt5WtnlWb/+3EvNVwWQ5uZcKr9/wMt5ytOD3JzK0wF1ljyo
	 v5u+xH0qoXcQCAz/uBNDpM1O9UTY7aXoOck6CGyOSEHXL9tmPd3KY/Ma88xRAzXQOJxkG
	 OqztURX5KMQtfnXvpdq8YwN4dSZILUPdb0x9lu4Vbs+vCEtb7h0MRHH7/kTdXp9BdUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23378606A32F
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 08:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23378606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRfm3334528
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 08:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=; b=o5E75lUHxnkQXzux
	km/g9F6zHRpMPZA8oSEDHc/3YZ/4B3rgBy7nOuj7AMiyLKkXi6wfJoPwWcX96O27
	SQliQ05xbFHaPimjuaaPsqwvbPvbgUzGoZddHpRp7mpf8E4k4PcqatuRAdtNS5JV
	z30oSqYR10GDZJAv8DnZR3Aq76XpdGYuDkrwbF8uFH/fjK/tBEQ9VUwg8uxXYns7
	TPrjfIpUsV1be5K71HKOR1GUra166OemHOpW8CasCpQU2AYyAjPVvHt+aQm3OBJl
	3JM90y51k5Qnu95X9Cxf0Qazt7s/d03Uv+6Pybn87gRqze77qeR7sjo00HZjNwbb
	qpr26w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22b34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 08:07:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1532011cf.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 00:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803673; x=1797408473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=A393C0QEx8/P858Zk43noYxPzU9b76/L4VZqv+legTmcy5oIN2m37hyN3HIJUFzyIk
         /F0u2AslS2+hcHm52q1oKMakGAWQfy4uBS+//65Khy7XRSFNeaubI55jQNfflLjxbuVp
         5U6H8UrM5bpmuMiuc2kN11q8ctnBTupDb9cGxPXimlD5xn+uJnsgBylf3XigvVIIh7C7
         v43d4/6sQykuibxwIXpxX3HQvSrpjes/E0O1DyNFDRbiapMAlEMdkqABYSmaung2qU+F
         h9zRC17o/rHXmj0fRWhBwREy/53YSBPYkxpVRfSmwF2ExKrWGzjGju1/fQhU0bHU9rc4
         EUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803673; x=1797408473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=LU91wo+NAn3/VeqGZ4P/zr/7m+rpfhe1kPswBkINCsSBLjYhGL+LE+q10qG46BMm5o
         Wwof/JT5pbZq74XtKbhIbGibNKUo7Vhy/Cy26NWynRafUOHpRbuzjnTR9mEIsZ9REsJX
         vV4QTctO0OP7qqUQ6Nmsy7Svyygu3sfeqy2MCE8N12WzGU6jVQZE49iY6Dtb4+B8tH5h
         8VfBHNbPG7uBbh/U6KZS58wpIp6D4ofPP/3M+n3e7KDb0cSDwqNz4Mt10hJyTFmbETnI
         bY2MqAUEcnTuli9IRyf32kxfMlOlGOVj8FhCI4Ah8I4n2X9MutskiRT55V0htaVnkkhu
         +iYw==
X-Forwarded-Encrypted: i=1; AL+hErHT84jPNFwNTYo0HNupCQNVSXgfqu1j7X/Y83ejOu+kKrdXfKXqTKRmH8IWhav6EuAPC0PbjqRy7aEvXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8FvOx5slNSTIMK8RhGgMyj0EA/0QZC0Ha7PpCRlouAUGSROW6V
	ccYQ7LBEKdXxFpBBM2PhFLAhC1q+S0C2KKjrBdY9TZC1Lyx1TOuT9QPQ0f6VbpYIjyCwcRvTX3E
	EQnn4k+DsrBMnNseY54BzJ50oAmosKFD9sn319qF5ZjuCbTk/DomVmB/mG2l9rohdqQ==
X-Gm-Gg: AZFdTZddtln0WLp1Il2paG4dzOo7ssyYNDVeepYHqXa0ob7l9J27DQHGYy5veodpAFH
	pnfSwq1Q29b0/rKTyfhaCXZfPO2B/msjA8tlXM8VsZ7wjT/NdpuAC7nwcOqgJH5zdBpyNRGeqEo
	Vc/R8M5+eBF0YXfDqSbaQ5pb3R6GE5+ksrGxrz+JRuc4uvZ179R6pHCMFjxCs+3cyEFvojAKxNt
	NDEIQVQUv/HPj5sNRKtLvJLIsrVfVzeUX+kZGhho9XFFUsHk+gTKSG45+cv0EttpzD9In/Lv3N7
	e1lXErDpOb6IcgUoUzv6xXS6IqqRQCAYLL5KIBL4urjbRAaZQYTu8aoFMloSrQXu6W0wVK+j1w1
	tu9nl7lCwVDLGMdzwoP5+9HIe0HhPilfk3lBh72qWhqxyOkbHApYz5Ws29Glknpajqdj+PQ==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5233191cf.0.1796803673158;
        Wed, 09 Dec 2026 00:07:53 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5232761cf.0.1796803672554;
        Wed, 09 Dec 2026 00:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:51 -0800 (PST)
Message-ID: <cf4a16aa-77b9-40e3-a012-ec4b3f97ec89@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:49 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2WEgAEHvrSoJWZlvUjPG48n0bzIgaQVW
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b190c5a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 2WEgAEHvrSoJWZlvUjPG48n0bzIgaQVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX6av6qzucNXeD
 ggsGr5KcxaCT+Q6Pzvha58l4R7Xx8u8jIc733ncUNUfh9H+uCGZ+Jux9GSz50J9ixxOTAKA8i8H
 pXBTjNRz6GdXwo/NlpYk5b20RG5ERt3Uu1qyjwf43m+Z2S4ZTmF6vReflAptP0mImiEkiPXYMTz
 KielPnFNuWrs7cAMeJK0CpygY00HVc4B3nKOiZFn5+NnZDsF9VPtk81Yt7zN6maXWy01tnM1coJ
 L0aag+p1+TfoezQcB1cgRf6PEsjNIIyEdl64yY2qFEsMsDTDjGJl3u2Gg2OIKgR+hORUPlfRPIo
 iuX7d/OEShz+5IFFrolZ03+t59NFlIfnrkQBq/3BOPeuddN0o3mnZyPgSN8Ve5R+wJvH1Z9689V
 +62VjDGVyIkhDtcfbCWWdm9xIBm9QSbt+CLRX+Pz5eFB0SdVqyNLX/PuNmKBJ5qkLB1uMdNOKZK
 O6Vd1tvBik6yTIeTqxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX9X2IlMGvmFwx
 fbxw19jDnwQ7nX6edBd0OHR5zFOyBPyPCDGm9wHvIMASbl6kMzRulQ97kN1HQF3ZoNox9JUaJr/
 Xcbv//MgZG9NMqxtCFnoo1LdWi3xn94=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
