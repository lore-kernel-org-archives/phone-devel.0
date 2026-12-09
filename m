Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827804;
	b=QnZKyq2eo/l6pT1TxTB8oScXWYptHL43FesZWPX7nw3Z6FLD27TIpDhx0I6YpkiTMJ7b
	 ghV2/W0M7t1l993lmoxCDqNu2ZCvDcHFKwBlR+M4hmpjQ/x7UR2dhE4bJ0CUlRDW3Uk8w
	 wNwWX5Rdq0mi9v2wbIb8zqXUVW4NlgKI1EKuudONuhuAjxwWqr0eyyK3UnHMQPlvAxI46
	 pMXIT6H5L7tZMJ3MOuluIEVN/gD/FNTE8COyNyYTyBcPGz1ddq1pZJ/Xl5R07sEn7XPrF
	 HFWQ1z37i1o5i/KV5WpNGozdYtc6himK+hvFp/Ra4BAJtZp1hHxGMI7Zv0m4vtr/0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
	b=Vl13EI+0jZWCjZUChxR6FbOxVHWBh/1HMIKIjyKUwLzTYlarOy90vBfyVk9DxhBnWLyY
	 nRooyo8jmAycqntbw36K6ELdRYsgtozXeBzN3bUBW/SIQ5a4BnoKN5ih8c/FXONGUM70C
	 Qp3LW4x6gelEH7qOsyLxdl3ucl1gNqT/jp+2HDzNrCtObCT05xpkdPsOZR0QsKqNF2ZIj
	 PBPnBgShDnxlvg84Qs7yW58K3iIvPlDJYU0WTmtIbBpD+AG7dOis5WpIp/cY8IV93Bfnw
	 si3WuTGhAWke2ZWFbSn2F4RD5ow8kGUdrRkatTAKl7mImZ4ifv+Czvh//PuFOeAbL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3012606A32D
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3012606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMSrO045658
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 14:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=; b=FWKX1P1LJ+pLA8il
	p/ZQQWNkxonHTVWOGd3vdOWIDKaudFMWcsiu8utFOvdFeLndTb/qgLvp2asuiKfi
	Rn4p8s3djjh7Tm4nk2KwVp1N9vabwJFFO3wVJ2sI4RskV9bwwM57eRJ9flA9GYY6
	0/Y2IpaCcDaQkiBWzyE0hgJ2rJohEsxx4jUUXGJtTba2gBoDr54f6mhXs4bLpfaY
	c/mn/zLleVDRo4QeAFMmi5OrMKrru1Yzva98DKrnvCSKtWsSrpUU0NS0p/F4XTiK
	j4c5OAgdW27BbyCP+4O/YXMT2WXYXrJhbj5EtT2ivrVxkW1Kea6t3c1sLw+ITU54
	kK+rVw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg4dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:50:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso12937185a.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827802; x=1797432602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=kQnSPA++m0ssWeiaFm6E5esN4+hhiTUP0fUEsMsNqmehHCp4+4QHvDTUI/aGrC/7s9
         EqWQPh2MpvZbW9j5wrsmI4VFL1F/25BQ3GBaUJbB3a/UXF2pVcrSCT0Zl8xJNZp3Bf3c
         A+NZSL6iZ2t6GKi9hDY+aYs1OFPydMkzQQGB7KPonP7iftJ93pD5q+OC6IdjRFnLmSSt
         DWnQsJWN96DQkZCaZ4zUtHXjED1/1FEgNZnYaan0JMMfNGY9Jv1a0qQ0gzEeCkkhqj6a
         MZa9oRivHY39JkjFC8e/fAF7W51Zw2G+5LsiFFsW0auf7PqtYXutfviXglqJ2gQrBSiU
         1U9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=AFPEz/GCFh25mkUynqiw5xbZ8AfsNbkN99yBQrtlUcGybvm1PYP8YpH7AabgSm4yJY
         iBc6i9kUD1MJLVtzufFbGxLIs9YB6qYQ5TVMt4RsV/GLem5BzGFPtKSUEU2mwis5Sbzy
         l3CVJCmBPC4sr4rLUTrNFvUCPDUYVDaZ6ncu3B+ZORYt9Si7Loxkemuf/cXTxfrxein5
         U2XdxA8AYFJHX67oQ1JqJELdIjw6R2SMvpXVwnkwe1eqFQVz5FVGdmGFxKbXLPN/I0uB
         Gb1yNLLeTdlu/eT+5/fno3bgbN46OTzwIxpHCNO6YDgWBwLuSQZT3bbPKg0AXXC9TRY1
         bXPQ==
X-Forwarded-Encrypted: i=1; AL+hErEUpaKQs3L/l7VPYwY5OzD+0R/eooEE0281+AnZdXr2X1IcCvPUoSqgnKyB73cqXuGD+I7PRDCfiPjsNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QZ0YAlzkepyYS9trhl/qs/3heFHwpDSNKj854tYeeJWA5Nk4B
	iEoc6iLBsdUphmZxnfFTNBFvZhUMuzev1+ruHkXHoBfRjqGfvhGJP2XAmpti5kftiQsqibxC+1D
	aYRWYQolmkrszt5P15eze7MSjZ9P9/Hfsnwq3aBwkRNcWtZnCOf/16wNZhEftiq20Bg==
X-Gm-Gg: AZFdTZfpA+9Vc2v2yn7DEXMEeq4n96Bx1ONFG4u6ojEIiCFsAIs/p+5QAUqY76+fina
	HIEw9JgaiY9q5FRUxpRtMdDrzw8ZMAnGKQF5IPoZk6bqJqxb/8U40qCPBQh0+vWAfOkDNbv712p
	BRBYhD/3xoRKrs1UBxemKsOaELeE/+by8CQt328xhMwR+7Op/1jK3qjJgL9FASwZQdkKAcBUKRz
	cLxl6hP/DkPPnlX9u5MRXVagJyNoC9GWIjOPR86Oays5g69RZHGHIrXI66XIDmAYWME6MPFWb3G
	cNUIW4j2qEkXov7mGjBE+kDtyVBbMz+GFDLhM8yvIi26lLYfKPtQ7RSu2U3tWc70NNcm52d36Im
	BsOXjMKaCOqgiKM9pDxuGZTidFBjuBThSp1G50j20GpCFQ/9blY5dCqw=
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225383085a.3.1796827801520;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225378585a.3.1796827801017;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.49.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:59 -0800 (PST)
Message-ID: <8b5b86ee-eb13-40fe-8520-e2451945ef13@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:57 +0100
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
Subject: Re: [PATCH RESEND v6 3/3] arm64: dts: qcom: oneplus-kebab: new device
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
 <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b196a9b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OQN141zOAAAA:20 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8
 a=EUspDBNiAAAA:8 a=0q0syt3hQrrWoPH5w1IA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: MnO8S7IScpmgt0QKT9pqenYEB21k9zGK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXx0dpoJY1qwxI
 MYM+SYuP+7bbe0GjKx02lnVBeGdqfpuPK6NQ8rYgN7Bh2uTYyZWFMDcqxejvM/ZCBmlfHjO0Vs8
 HVxZ41TmgSG4bqpwBTyBV+tyElz7II4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX545aJzkzCJXR
 /0rrvGsQM1htOnIhHF8Of8xomzet8RZwwOgFoHbzeX8dDi9rs36jxB9Dx60om/skEJmdyY5RX04
 lcETxIsusOa5tZZCdrey5ngtSkUZS5QeiRd66NNrMLhrhC9jAIJjpIriWU9XxuaHdmOX3XjM1Qp
 EkirO+WaAFS8R0nxgO0jdnQbzNa2CNBcOQwGDQXp+aqjYzV9rTji8JrTlfsCQ31UdZxtmmi8NZj
 WP54Hxe1D/ZtyqWc0S8cf0umEWFBRLl7lMDiL8Pw3QhKW1AUEc6tc4jLr1I+sPWdt8i3l+FWpk7
 t6DLjJnHT0NO1Z7De9kC/Ot+XtD8pStX9HhYzo6nNRMM5Yd9gjFvI3NkwKoiOSZ7nVWd/tt4rzq
 7T/l/ZTmS/HhFH4kf2BJ30xi4XrP1gPAF84pVxh/Qz0yqYBJuNoIW/JpTz6X4hriW5GXstJDSlc
 464/6U6Dr96ZxNEelMg==
X-Proofpoint-ORIG-GUID: MnO8S7IScpmgt0QKT9pqenYEB21k9zGK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> Add initial device-tree for the OnePlus 8T. Downstream reference is [1].
> 
> [1] https://github.com/LineageOS/android_kernel_oneplus_sm8250/blob/lineage-23.2/arch/arm64/boot/dts/vendor/oplus/kona-kebab-overlay.dts
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
