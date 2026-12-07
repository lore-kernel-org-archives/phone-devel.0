Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647696;
	b=vSfPVzdI2gKlbJT/6Nn2VzNV4devC+CN9b/OTaBiMvlyL4xOyx9U72jbBr/OnQvHpTBW
	 5cVb5amYX//Aj+M4eyp/z+a8Y/nWHvIAyFOEETI09/AueFfITLjo+INYHbd8BfADR2D5o
	 CVdspklDkCoO5BRaTpU5QXl3ACMkuGOz+ypt+gviB5U3koqoAeEUlW8U2YP1thuJXTofu
	 nxSm/5YvJOyFjfkZtzHKkmoElZ0KuSxpB0jTnjGakyE/es6ZOsJ0pfg0IPPWEZfSrVF+W
	 4a1j1obgdh1v+I/8hmQfN0QZZkRZG+mzpBpi0nx8d2OgXN4gyEDzXfKEQWXDXsMhDyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
	b=mFtqcGUerZjzOxAYny5BcDRD7RFrxLg8aRBa8b4Vz6U8IzReYMAVRCN8Z127kL1LzFDy
	 g0BnOLzD0CgAY+yZUHRaPTylibBXzFRwRTtcW5+fOvwLxt7p5do1FELbNKhUC6dOpSKEZ
	 ZeJbRMv8yrFkw6VvBWCpmNJ36M3u03BPl76IVdQIA7FkGWqTako28YJtR5WPteBGlqe6F
	 f96kh9uF8xzQJb+Tdco68TH6e0V3dYOosZdKCk9hhHutvB+/cpCMHubWVxRV9aL/Pzbxa
	 oYRyQa326SZ5wMBGod6lAbP2j0uMc0Hh3dcQe3NTCX61V6+Vyz1v3iF+pPZ05YHoLHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2F1606A336
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9rx2876652
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=; b=SIcOg2TidJhgrkzT
	Gxhoe21vpVZOc/DKtc4++ix6MXEn9+8JujlS3tTrSB1eCoEPXesEFU6X8xSpTwd4
	7zj4X2j8ML49qP0V/eZfG8TH3tUlmC2GMVqYt+NeEBXu8HA/sjmNsQuLWdaCzL4u
	eCpHqGMMV9A5TXBlP1rD7lS8UZkKkT0UyXod8JXd5yb+DyqEYpYOXLFJksuPCaDl
	xOd8YAroVeFOfGSHPf8phlPiz/4SG9i/u2A3m8aKP6DJsXV4ukBjl7lVWeA7hN3C
	mlMttaubxov95eUn+17pKR16SOFK3ss33int/U2angybFx5kbd/nF5xm38ZpZgOf
	RX1oGQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8rbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso5662421cf.2
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647694; x=1797252494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=FVCNF6uRtzGWSWax8ek9P3t7xtC8fsb1mZ24tu2hCoDTVVAN+B/wFCPmLVHBItIYIC
         FAspLIin4GsYqt+jsFld65ozk8ojvuYZ0vrFCAT7TEK9fkurRI6vI3+o5DU6b4qXLsJa
         vc4QWenspMYi9vLdlkuBh977poVUNcCV05yRrLcKTaCjYnukLou/xBhQNFvGTKz5hIKC
         ov4N7AM7VhCBe+iNu49jrxohbbZ9KL7I8yLn/u1X+XeqwjgagMdrqsNMgorJn8e6923o
         4Wyr8X8Wg4V7JxWqJO2kQtNsdz+8KF73g5IArNiEQuFW69YveIY7Qmep5913wTUCtpwz
         GT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647694; x=1797252494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=XZEqXy/AtxUaD8SlsuxgPOWObXf9i56GS/WixX0SE5TN3SirXRkFvtRT29a20MNFHl
         tGFKm3fJKIb83wV8CxmkIj7/rV+uWci6Xstz7cPXojWqAeRqzHVgEj9yQBlx8fUfM7WI
         HIiaRii0W7Aktr5b/V0tG5XV5pq9kE2y3GeSAP1NNx1r6ZV3Om26bNSEnFON3xAh8wH3
         Z0Gkhu2oyy19eVsoRMixO3t3wbMsEgrDMXV4Km2hJ+v4JQ7ERLTTCyS22vyJq3fcK5zA
         kGE9QBHBoumHIi0tB4sXoXCdT1foS+yYyRBIrB2KDKMlto0bBmBENc0cmFuEpykiJ1t2
         DFxg==
X-Forwarded-Encrypted: i=1; AL+hErGscpVWYV2cQcqoR+D+sundgSEAiS0MTC3HfmOnkMKC5q4+XSvy9xHuuFffgf9kjurlfkYziq0kstXBYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/DvQy24+rn4yMjA2QtF89HI7g7OkXJtkxZb+rYj1eUzIY5vcx
	u31Y4RBPCI+ndI/XEmNnma1GPTnAJRoeny/tWX9tmKAH13PDYpQTA6aMx5o3JWV0yZmqw3yIQx4
	3a3A+h1E6/L0byNowDcExxXTsyLPgI+P9GtKNmdPSMApCPQZvZce5jbvlNDDJMbWJkw==
X-Gm-Gg: AZFdTZfsXRZsDc0SPoySYCrewR+3bpq4eKb7PR+DEQRa1jqiXYt6X1BzdbG2tRUoR29
	3KJ8tk//SMUSeGuDocJD+PuRDLDd29bQ3DN5QP9H7ryGhnjoJtQAC4y5JkC1B/ptmTwbvkbVogR
	s1fMOd5oT6mAgx9Pxx64MsWDWlNqJMz4Y7LTn4vCC8DLFqur+WEcUZwDWb2QUx06y3lTfwNNYpM
	6l0pupl1YfngOgnfbZ2/XuuRBJs/krR6RPglkX6Nd1DxTi8RovJ/u2rJhjUqTiN1qLoZRBQjkZD
	N9AimuWGl4u+EbyPwQbiGhzhuYJzzyWkYyIwgsiiP9bt9mObmv1HJ9tBn1EQVPYXhBmqhGOm968
	GHS1D/gTSaS2+SuyN3qNTJSIikU130Tsj0dorCw8xeI0LCUmx1SnZywbl5NkPg1G8Vl/ZFg==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105142191cf.2.1796647693757;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105141871cf.2.1796647693322;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm422244866b.52.2026.12.07.04.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:12 -0800 (PST)
Message-ID: <f8290ddb-3605-4b05-92d8-d76804f5351a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:48:10 +0100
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
Subject: Re: [PATCH v5 05/11] soc: qcom: pd-mapper: Add support for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX0S/93ERxHBeC
 el91fY21XXHwWNKtu6KV6+NFmOOP9Pw89TC7waFFqpUqCT0VFTuaNjLa3NTKVM7VSAL6QdWA4zs
 lq/eNwVyBbEVSszsYXGnkBbomEN3Nf4=
X-Proofpoint-ORIG-GUID: 8as_zM-qU80VP5VBYpYtIL1t03ue697B
X-Proofpoint-GUID: 8as_zM-qU80VP5VBYpYtIL1t03ue697B
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab0e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=JMGseMpq-khxAYLMNQgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX1loC5ZI6TZQ1
 +qLkwi7oqD2gyeAfUcDvWR66AAmQVqrU7Jpp1Db2snG6ShAjmTpR8vw9Jc8xOoaTtHk/EoN9S9l
 BY9L0qJck4qsL/YTQYkbWmuzMWhjTfc70XhRFK2gT2SfKioNR9z+6m2GPVPkG4+HmkxxB9srtHK
 KEN7JToSXJgbi/B8sBmQZmiut+sBahShZ1A1i3iP1jcYTizBRotonBNqkkrNu834/Nom7h0Mn0i
 4OuXKCKY8Y/KAS9yGBdRJFGJuxoW6zeJLfv6IRKf2644pJgCXMHttbZMv+jLiafzaW5qh5D5CKr
 Zi5mOBdgCRbvyF1zDbi3pCvWzYU/WGP+BUvjUcnrpiPhRJUiPMX8bni8GFJ3b/8V/UEr33p3Slb
 C2SbXAH1U3Z+dby7O1Buu6fYqQyLHm6iEv7nqM3m1NzFudIFozwNjoAylApQSepbcs8Fi1+q6t6
 DgcOn9dFaIs+mr9a0Uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) has the same remoteproc protection domains as Kaanapali.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
