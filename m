Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916832;
	b=sk++uDdBdLTv+K5an1/dCWWCqb+hplCrTbkQ2M0C+KNu2tq4c92Wp7fAkXQJjFr/uz3j
	 ALousJ5nvZahIGEZt7jHzlkR8aRYyOewL4NZFacSbp0DMLnBlNS65zORUT+6Ffda0x6bf
	 h1Gzg17PxcBseTnVnAWhUKx4qjzFzJ+LdeF00vGkUSC7bcRWUsPEiHnrS1jTpjilKgOf6
	 KFyG+3t6ecHKvThDbBgVmWxRTJelLNCG13B3N37UM4odCBhza2LBM9vXK+mUELNdD6S/V
	 35Q1sGdMmEEzBpP7klAYblXWXoJy7pRlt+QswzOernA0dorVlFg4nQm5jxaAP0pWmKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
	b=L+RhXlO3psI7cwbBYSDUnNNC+bVP8cMdcR0gWP4TBXYtDfJrP1SSKIEg8XcGTkE96ksl
	 XbOpI5r4FbIcKlo4fpfoEB6L4cfXWrS/+8ha1RXjWPpmubMReNHpOBBGz+q0RCKEcj6hd
	 IlxyUtVV+uV7+KWoSdLoOtvfWK8LoCMy8gsXk9iJf4TORrM84uV3Io+ec+cAC5SRdY0VS
	 FnrKYcRhc5iax4Li1T0oX/SVxExson1OO3bd6Bj1zoavFzAz3lGRfziZhUNkNCMIykLej
	 zKXvWCiT0QAW+p1tBCUcuh/kRyNr5rbb5Td1CAVlgBLOADUhpLgNpHPMxOrJdX1rSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fdzG/fYq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KRsO+6/A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB26606A334
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdzG/fYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRsO+6/A
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD6BP03749601
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=; b=fdzG/fYqxXCJZwnv
	tZpo1EzPgR8OlsB9eNt4eSYilDsk0E+BzT6PPC84dq8fGodDkTCOekPpR2ckWzAF
	eCmHuBdyf24PXHe+bgpQVz1n2JLCyDjhYn5JahP4EkDQP9gksF6af8SA1ca4hoUm
	QmlW1uPtyVdmhqtRTTZGU+YrefmwegB3HuS9nom97xo/vk8MN7+ZS93KtKIOspiu
	4Hlczi/SAMPN53zOKvwcynb6c8QqwWVK28S8z+qyTkidXvOAfO5sDQbXjOVfNpln
	PaOToTZ6GOfcbtIs5/wh/L64oJVMX3rPSxig71TDV2NW0nKrvqlAFZVhBmQpZhrg
	/KZYdw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphvpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so211173e0c.3
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916831; x=1797521631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=KRsO+6/AdSX4fdipDhhbP6SK30FU/YQ4Rg2H/EzGpIBjFdbrMRMzRsY6SNVjg5YITL
         EzfFXHQphOSSFHyo1HF7Vx2rwMwIAFNTvlcqC7ejfI1k7t7xJY9zq0SVbNfPvbv8H8v8
         k8ngl+RsYqyAYbD+Q6B7GQkc3ymZ2MfgwMdFfvtQtm3GLNBH+2sGLBnnkf6K50ulpcCp
         hzSmSrLTdT8nHNFIBIDpMIecJQezSuqREviFQZ8+fhZ6Z114HGSz+qwfFHkazz4GA8ak
         12BoaAZog2O8hR/YrbNGTGd/SV+Sc0PQbKQQDF4+vcqbfHKqpbbeTYpRtcunvdU4sWZE
         VYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916831; x=1797521631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=naXLNawUEBm9MResD2Lg0d9KN7errExGX0nwiAroLg7z46ZOiFMx0a2UV8fw4uOi3Q
         l40z4i0xT8GJfBpKW5To8DUVbvYM/MLz8+vdsto50iSol5gykSxEG9oYAgHmrZH6c7ed
         a81Qq7sw22tzHRr8SNKncsLnGoE/Ztw6PCwSe6pIQif1Cl0vHVqvbOMN5RHjWXZbWlIk
         4pGmJ6laYi5yBqu1AVxTYp9BGKZUys1RoiisOX5X0Jmye55sA4XTPLi++Xb8D/pNPAhM
         pPiQkmLs6atIEUKK/hibt+WF31a/dCTXU5OMQ22EUwlfxv2axDorVfgbldTgRh6n49Qm
         fy3A==
X-Forwarded-Encrypted: i=1; AL+hErFoC38VmTcY5EmsZWE9HpyMbsJV9owXd9Md2F36dr6Bi7nhiUoCVc/v3HlQmEX4PejoLrxoNoYWZ3iTkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsH6NJCDghmqsN77Uj1mXVFUQBpRw6KfwsmvqCMnJvIuNF109F
	p/TUSW0ncN6HvJ0wt3ct1IlixmxDHJc9KoDUhSGcAwVOAPXSCJjp6zP3MSK827W9e0MR9Jj3JNl
	5RENCcnxOfUp9pQeNZcBbc4Ehhzu+rWIEJcaNOmabwsBTUudxgG9T79WCEt3yE0pdTw==
X-Gm-Gg: AZFdTZd/rZGwbBC0QZCdlKTUWFhL3vLdoJZC4Ez3YWtgAQFkTUibU1pGVsoeUUeH38k
	nTeteIE5LVuK6bjHhY7JYiMyr1rkZZmCnyArBkdDVTnkfU7JOWbAN4UEON9OJLohFN0UkbFdmxO
	ode5ryGNMzmNpNlwbKVirRNX4fSBeL+OmCRKxuJfVy1Nvjiw294HARXYByWY/BfkkcjD4rM0u/1
	jDzxJqVflQ+gKVNa6L2bwsszuN1zz3mKH/OXR1uKMGzg8h3j/WVfoBBt2pJ4t9g2PPtdPKiE0VE
	WkxwaUr65ZiHJr4Ib8T3bDVBqrZHhF4Fuxuyd+sNe2abVPbgVCphKNYe13nx92mAC2RwQ9v3LLh
	DNBzSQORHapJpT0CUtoWgX7hnB9X2TVP4MD1X2QIhcsgFEQzrhDKuxbzbJCWi6Ejq7kRbyBI=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709658e0c.2.1796916830786;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709625e0c.2.1796916830359;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm202849766b.52.2026.12.10.07.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:48 -0800 (PST)
Message-ID: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:46 +0100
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX023Pr8kyNI0f
 BJy7o2FTvT1a23S1Ty5+iJHdiX17MAxoWd8JdD4sJuG2Vi5h1NcTCuKVcDYf1cPbkRvjzcDFRUk
 9yrj9yl9E62/SHVOpHRBHEc5mofKaWqMKgiThdULHKtnV/mISkyFLeXEuP3N2WLQ+ZwnB5fahnk
 ccjP8dKnca7w3p7gB+j47N+WCFDhMfXXydYZEjbBByEvg+IJnUhQc8AcdLBeRqCRmGC5pflj8U8
 Mysv/kciRVcflZ3b0mulEIuDpCeUpVSHAtoCfjFvuGyh3ziVkCYOFhSVe9k/liwvnS6icGYG4eu
 rktmc71EAlInfqubJH4E9WttMRbCzg7Rj4W9zduRnUo7n5xYNuX0zjr2mnn+LZTgUfyqpbGOAUu
 2FK/6guhDMyG7eaQNaN0CB/DBJzTtJlrsLuZomhuv/zbfia/DCHKVY8MD4VHIF7RHt+CH3Ywl4B
 Z2JF9SqsXN/fgc6hMEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5oRRuuaAdrfJ
 hibGLwd7KJ8MTbDfo/WC1roIOwtT+RQKXYiuJjD1FBs4Er/WMI2MWW36GjXI/I18ky7+NDYmHFV
 VjUmhXoH4B3IxQ9D39/taVZPI1SuegI=
X-Proofpoint-ORIG-GUID: xUEv9mrnJlQnhmg4O52owrLRyYGpP2rZ
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac65f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=RgBw9RmQAAAA:8 a=5IUgFBPvlo_uhesPDpUA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: xUEv9mrnJlQnhmg4O52owrLRyYGpP2rZ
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
> Mark SC7180 as non-secure so user can run arbitrary programs in
> non-secure contexts on it.

Have you tested that to work?

Konrad
