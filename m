Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238658;
	b=FU2wzWPOG9s0UtvhnVWgHukIwtgVC/nD1C1YCUfzQA62tVmZYiC9rB6vM6CavZFv4FY7
	 r/jSdXspjRxLtOZTatswz7gdI5GpYpViONOuJ/z074L2nD68wYBTBubHOSIMKr7zpPOxC
	 aS+hcnVwaguac8ObH46awGsETofax6szLCb7pToGSkfx6Xwi4MLcJ+5N82TgjBwuCRmOj
	 VjFfOYj4amyo14s5IWsDZW9c3GZCDFnbBKoOGUeZybzuz5ZbiDF9+b57qISSCGfLHTZUK
	 OAOL3ODSERqpBGQ5l/NjypV4lEKp3nxjwD8YP0CujP2RxVo0RfV2tp6VREAiY5LKaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
	b=XCxldTxjXDy2VwVPJLW/jhWabfJQYpolf++SC0nrCIh6IDxldzogjHP8cXmWxM+PT6AA
	 fpKxfqalOpbKmKRg5N07cI1+Zlr6vhN7tP139LMkiz8fgkzRQwk8btFEYQQmIFAnyEm+X
	 Y9PCmnZXRggoL2UA2oSWYdbyipDXVTr5se+9iOOC1SMyf63Q9NfQlCYGsVzoBSyDLg35Z
	 WMqTZOL3LO9TfUU7naPZphuFXVCnid+HAOeL5xa2vndYahXC7E1DjQwnKFVsk+1I2tCDc
	 iXKWFz5NELLlkOA2tsqQXZz/Lp6UQyaWlVSCQJ9f+OO7Cvw6qWa1SP+agRn3tgbbGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3338C606A31D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3338C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VA843409004
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=; b=Y5BQj32hROWn8sto
	gxOZ3zbQ0Cm/KsX09WAFVyDk+bwhsO2KuMEXYCVyvEqqFoCc2I5TMrPvS9VbpmBx
	TRHdU1iIxeJRNqpHIB7gfaJxnTbzal8+hXhFsDIUDvZUL33o/EyAawrUWcHyBJSZ
	e1TWMx6Zl65HR9cYi8+1gmCAkTOZbH+WEHWfKE0p/82CqB24tSF07MZY91tUnAG7
	NJ+iIZ+8lR/rCpFEuSy45dfqypR5MCA5I2s3DASfX0DY4Mn2U8sjWiXxGeqgRgH9
	se+J0hgE3kKbWCckkE/eCvzP/r/Gzd/SAkjqze9XsqFduvps/e6Xf9sszq+XV6aq
	Y9ZukA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw5pq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so5412831cf.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 00:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238656; x=1797843456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=Eq7Jy73X7MiI45TG3HAHjaT+L+R2Ub4CeRy4Cwcd+L1iWz4is3cxo0yJ488qsND54v
         k/hsKsWWavgLcn/BBlKY/SX/Glk04Z+EK8Ofgq8AHAUoNZHe7/zM3WVUa+PZG6/P9IxG
         IUNKc1nKRxvok7gvwJFEz1nWm6q2stxjzNxQN9xc6+nLIjJXItZZzd2z9r2KlaWRy4B7
         5kDhHicf1JjTWJ/cFROp+Nrr0OH2VVX+bPqo0biaE2gZ09cIUSxHR/QW2lXZruyll4oI
         jciWJzHtoirnj9w6QHwIiGC0N417QWb+31fZZDzPK0aFWFE4uLlBgtPplDTHUDqi/Em/
         0dEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238656; x=1797843456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=rbR+XHkbG5V2If8x2PcJlQWhr5Kv7SVx7IIGC38c3BVStS5V9/iQscpeQQ+2saQcGs
         JT1igZGZEmNGhEoppbrMVcGtCjcHl/SU7d5Rt8PRhx1q84MmIfCNW5ZUXoPPU7+o0z8X
         oluu6b+GWIa/7h+Kx5WOb44i0loXLMUwKLzG51IYknj/iwGweEqgmRLJsTDr0lnI69w6
         z5EZZD/qftgeweIOG/nWYkomZLBDHewsqhm5CvhbpYmSE9zMbbp12wPQB1B3hX6Zfvrn
         9V7M+4viJ5lhr7PiQk6xiQfXujOHtq0Iy2OsTs1OYUznUXvjomC3XC74Vuy2oUVWtM4v
         qaQg==
X-Forwarded-Encrypted: i=1; AL+hErFj9LN54FCAnWzTna/wRdnjtNOzVd9Jm5W3MpJ7Wb7qyENhESiH4MgCTTKIa/oPwAdiAqSSIhbbqinPqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z90mIuvif6mdaV/szrmZaKyK8jLGe+nJ5z4hUwjRWvFwLnp6YkI
	4gbNF6YTUPl5sh8Xairr0DzCSQ2ZxT4m62MLPyjHE7Oz7MegnwfEFTj/PVl9Ats/eMWPnp7LhEC
	r98txiz1f9wnkqYOtvdDB0UbDA++XCMK8wzHj3Bhlifu0Agv1ALH3ry+Bm5sAIinPpw==
X-Gm-Gg: AZFdTZcIOjUjGka6K1DPQZYmh8/ExAzzlLJioTpjlDamTqCfcvN9UC6SBEHeBbZqfG7
	WlQ6kb3cSrk7c9hgZ3b3/ukvfnVsA8Q2jUJ5PaN49JJPvRAzyGPs8kwzlsjJyrGMxPxpMx4576g
	EIMXgfW/z1EztLNFjOXuClj9mh7cbt5TUyyj4MJ8ZR/ZNqS4YACG3v1/dtzU9POIS8S0VDhrisT
	EdarqNi7PT+Lko4Rc0zCetsBx319UnTSGZLmVclJD/hQdbyvEKcOupn+lJ+tozCUzzU4/+GGp4g
	aXmePOlx6voJnBu2HbrgkcQud6XZBzE3FT2wqL8DLhIio4jW3syhVd3P4BvPep6Pm6iL/oYW676
	sWcOh6vdZrRwJ8IDJuuuBVJ18PK0mQxFkXWrdRkKh0YMo/NFUnaViz3Sl8PSUxe737x/lYTQ=
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354601cf.0.1797238656390;
        Mon, 14 Dec 2026 00:57:36 -0800 (PST)
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354291cf.0.1797238655926;
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f6csm152514366b.26.2026.12.14.00.57.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Message-ID: <8f00e355-65c2-4b37-b054-2ebb9b568342@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:57:32 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iekDF290HPPqXhr6IL6q7pherYlXHq1i
X-Proofpoint-ORIG-GUID: iekDF290HPPqXhr6IL6q7pherYlXHq1i
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1faf81 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX5/CQm26Sh7Ju
 I/+AsCMaGGPm5NAzRGpT3sI9DrqskEe14kknB7eNGr7mMNPb1579pNIgMg150f9C+jpquD1mU3F
 tYQK/6GaNAnyEVzHi6BBx/JpJ9Q32cU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX/pW2WR5TW/Y/
 bVX4zminzEWoXTqcGf3i3suyZ9F+2OxHwggfZmP5nZnIX46xOCY8w4gMxeveLhv1ExXtZdTrDL6
 46hjJSEoPk7v5vZXHkPR3ZHjKh46QgKBI1CSOMBc1nIefHMbEiG2PlDyIH++51+Ub1WLBmrLkiN
 PPQcVNq4pW4tS6AQCqOI8eusV4MhWY4qqPZTdXD+utbyTqOhZ77lRyhkyR9AUKpf/VEjVDB9ktY
 gZuvkBjWRj27cSLeftLk/hgZGodIrSk39T3FDdkfLJpdYmjvINPiYwICQRp68GtfuQjB1Skh1ax
 JVeAbat5dLbcS7tA50nBQri2K7a5F4AzcZnHUmKZuc++lUtSJT3hNoS6C7zEuEKkFXUWnrWobxD
 07httuUdl0ZTVhOuYqxBM3rqF5j3eTM3StFz2CnKYxmyQHtQBICNcvUnanzvUJcA3cxw84XYVth
 Hs0dfNJf4wzvDs8ylgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 9:33 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
