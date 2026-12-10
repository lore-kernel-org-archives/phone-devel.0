Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916256;
	b=U8j0URq64y/MTZ/GK7lCFMIX0PpIKFRn0CLTsEzeoLXMQ6v6PJhfpspaJK4WCXRFPvWm
	 kh/rgS3pxVhwnBRsquDJS5Qc2lPLfBzt9QgMNq8QwE3DJY15KCc+KPR8zMT5+e5rp80F+
	 sW87aCA77RTzQ2ZVmd72a3SK42E764Qtf7NtRfdYFzZCFJlj9UhiS+qT2woFGg4B1uX6h
	 xVQ3LuGR/Ugs7ABJ7+4o4duqFbH8zcEw25H9k8fxTm5Iacv2RChObgLvSMsaptjhlAGkl
	 8raBKI5djfAZH5+ilZxVzUgRBNQ43/dhq58HKuzbKgU3Zc1RXHcY0YX6QUUTZC8RJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
	b=2cZVVdnH+M8nrfr7JnSnKtx2JCs/WsgCmDuFuTYOZtRZytya93LoHDqMP6Foi0MBevmD
	 Tsh+FMKR7ZeJVwrFhRVIKFCkO3ubLHN4Y4Icv8W/QAlQXAjHKgrzqL2To1AK+aM+qM6kz
	 t395oNkr3w92g3XXb4jmDxE1NwhgZB0BfXSBafW5OinVdnY2v4pTstvj8Fq/NHn06vAgs
	 xu/+5Pju4JTfxlr0JBU6oYR1DEpH1ByuAEAr5310LM4RAmRZAYQccpxpkkPsGTy0uyddc
	 sa+IhNrqumfa5OTTkTi3cURhESGSBVoDgKLpuHJ7grWcBaKU5ms/HxMCM6g/4Nw0DaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18A0606A31D
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADs2qF1715581
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8e7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a39a014daso27905985a.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=RSN7qgVp4pai8dbUHKeaL2+Lz2W1KSNclsvbUYUfu1G8x+cN4UYPZIIL/9Sxo3n2vZ
         Mipv7yfNq3PW2Y6VyYyWsjBuNLs4UpxmTOAcyG6RosNfnGhmlettdmIi1/YpdqB+dCxk
         eZk4LCxMDsvnX/4Nov3OrJyO2kcWDWBJTMD9A7t/6r5Amel391/UMDRY1tZsGMlIWL96
         XjgRgZ+9B8Ghpz0r5KVC6d0n+LONnup5tEuEzsbc8pkUhjgf4PshscbW75q/GH3uTQ1L
         qng5ODIemRGhQn0z4HbDR3Gt+UzrKqZcMzAx+I/ERooCVvS9CMqLrHdu8V3R2CzaokSj
         Opag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=z61QQpMQsLXmTrkWFXcSBiVLzlwaGNvuecS9r1MNqo0mYEkwx4BrtCAHg0AgG2MeKB
         R+KCVgUA3hZ3CDKFIUes2dRaGquNyRCWkwIR/6KF8s6Yi6PNdRxC7GIm6namW3AyJnP1
         yn1lSIdS+BdDLjtPyh1ABYbwlLOKPO6FD2AWqHICDQUBKH4B8WN+1c9vqW7EbphRw7xM
         3Vv41wIPfe1PhjS56AtY824bL34DZf+9/SytjVKGdqInXMoBpnl/pLesY1iUXDki1Wmh
         DMPq5oQQcA7+vc89dZRLP4745kprP/g1ThZVuh333GEWVJWtqn1F8/V5k3F1qL5sfi11
         b5Ww==
X-Forwarded-Encrypted: i=1; AL+hErEL0jObq/gd4L6i7DgvOAuYQ+3eVJxVFIMDmrJoCGQy42PqBEhfCs4jOdFFMpEj4zKcbmOh8aTepuWtIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vGVoDPcD3w5L4KqaqPL/s9vwXAUf4Ijkw4IBTPvIMjX1a0Unn
	L2BzG6xwNsD7lBqhQbLr7tiK9fI6hqmoQJAM6tpVGJeBoAthKYf2KbUjL89U8rTcwuc4oEpLGUW
	cgkFbwDUwVheFS5v4AEEENMCd46SK7gzIhl4ot4H1+uu0JadwkQ8rks18AOsjEOsZnA==
X-Gm-Gg: AZFdTZc4tuqzQWrsUhCzQyOR3dO7rsrjW355GnzNmz8hfJCmsUU2tZSTav+DTYUnIko
	irJlZQZjcVBPtQaXz9NlKv2icEkT/zKLAmBZ5a+StQVFuDpTRvNUP/KFbZL+olTVe2NCIqWzMYG
	coog2sTxe6mim+PiaTgR1NZSNyhbHq84F4rChG+SYUybTQqVxpddVMtptoo4Ra2gVYMZVjf34lt
	3GajF76ZG3USEP8nwdlDlbnRdxA4j1dc7P4WZG5Fd9lsvFEzJ3R4BiTNsMHlN/jcx5qa5xWi1h0
	CyjfAWQp6cEtH430wF6IATeAd/VEOfj0pZONo/KbLZ/qjDwJwVHinH5ZJVT3jDzkD2BGfwtTrGc
	qhE37EqVqo2+mUmS+mlwkRqYcAAh+XmN6rMsp+bt5Ny/b/nHd/wf+xxDm+kH8JK25eONN858=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744909985a.2.1796916254126;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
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
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yqdguB5JXaVPvj5qx4nAA-8A3lOxPgIb
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac41e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX17USfDWjVg+k
 Vjw3KoD7C+V+wZMGaHFAeUEeADXAe06gWlJUhTnXkPzXeHWdyTc0Bf69Qk62kuKrWBJLLXG3fgx
 NaOk0uQaMTc1xZtVw9EELzeKk1ppA6E=
X-Proofpoint-ORIG-GUID: yqdguB5JXaVPvj5qx4nAA-8A3lOxPgIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+5EVTLHYwtCD
 jNePLJRbxmULk/FjhuWMdFwFdGR3rP9CwI+prKXFIh/7Cdh7lBXP9V8YJhoWH6wWs10bxyDnMc6
 16YC0NFb/TAUtTHXHGRndAH2YQmDWIWB6SCSvG8Lp0lIll2n+u+/e3B1CPDPCT4y3Sq0R4y0E0v
 6h4sy2KqPR4F+rgc5nmitsPLok5QPrghekrLVeU7gkk0IJ3BjGeuajq4fdZHa/Wg/rxADld8hpx
 fh3V8bNc56TLpAtqMql4Z0tC4VKayFTGvB+4ObFwvi07OO+KfeSfJikaXIBxmGHHASOM0N82ur5
 RY+czNCIC0dJoUzj6po227XONWhxh4xdWr+YssAAWfk2DpeHk/sfiA1elIYUN/H45xaQqGNf4Lz
 cY+s/IXbl+9uJ+4PeQPZCvVsU0ABoLDwWQ7EtPRigqpFWuop4W886+UaPOyBBy5cXn5XgtHIgML
 4101D/gMNQQ44tMAfWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
