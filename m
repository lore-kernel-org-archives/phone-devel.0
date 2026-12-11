Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997960;
	b=Hh7R7JNA9+l2tht2NTEHow8IalS66A6go0HdYutt9bZMvlvS4x6Gn31/6tNl7b7SZyVQ
	 7QHXJoWU0ylxiCj4FI6TDwPSOcBYhWlkmpmhnIzWylwjK387rEM6CFGB3IN2DfgnEg3zd
	 o7yxTlCO1wJQdYXohhOZHof09fKzqLTMielC6UqYlIR5DNf84tQGSr9WY3GZi0i38jXgP
	 wH2ijSiI0qP1y/6zWzCwDLYPjEY74bHnBsTFLDCahzUjgxwxx1vmu1BTK1DwUHK/oSAW+
	 Klgn+bSKNga8CjD74nYuw+GcrdY2qfnUDZjaK/4kaKReMEOi7hQLDmuLWfqTuCnl7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
	b=H8TmJDpRk54tg489C8KINZEZFDCbH+pwJC/tmChKOdlVGnov0lsB0xbJuqPN6Hq7IK/K
	 kMjPerOmACfh35D37PTeaXqKsGXmhNTndsC4bEGScIc79I5kdkCrlbAQr1ON811dZKgse
	 DKGp2ZihpbMc7k857MkAAeMs1Rkbx0/lL13fq73b691/lRfsOfHfWYPzWCCGTIlOPYOzN
	 1rnt4lo+V54tcLoIpHve9HzviyBRqy4PaUo79qQgkUynN5xNM5U6203OAFcHKrFaMWnjO
	 ZGgcRUoTuAofFfPIHb+rrgJcyJ8j91eQGlPZQuWsGlYsGeOyqolprDAcPQ3syXsL5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5856F606A68F
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5856F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pQBU3882592
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
	gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
	l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
	P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
	boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
	wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
	l+MZnA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1k8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso57540e0c.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=bVSO+xnghMKNnWXLlhDfsbvKJG+lBEC9eHXyepoqNw3ueVKFEMJQ7/dk08lU6fGHEf
         ioO8FkIV/WVFZ8NIJaOQXjxyNoTIaH3lCrmbcAaODIjVLjHC3BtumvDjlMi1P+daWbQ5
         8VqWJnyIDVGbIqcfECm9XVeMPJMSFaJ9lcLeMYg/343nwy7XbFUeMLNwSRdBwwe831iL
         iCN65nNPOtAkrP5L+N9os5/C9rzWgdgi+Ezg2Po+9QIUIDCoHN0LrU/ThZOKPI9QbYZ8
         a7mCltwdCuUCeLgqTnVDqsDjJM2A11L5DTFC/SMBdVbaC3Hd9MnC/W9wflONUxIrx93N
         kCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997958; x=1797602758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=vIkU+Y130a8EeElHp7ngGJ7PMCSwYJVgfKiobBFCabwhg/AgnTnRvn28NwcJsmX5bQ
         Yh2iw+1jYx/e/K8aq49EqAL59w65whL8BX748bECAF7K3HKUTqj7z/I1O9R7hlFXkdEt
         K1fooKKpKB2LsldJL1m1owmqCclfi8IGf/99Sow67IIirq/R6JhzXr+p7JmFT7A0gnFN
         WzTHDtqDRtpppt3f/JCHnpBFSIB1NHbBp7VdklszHYKtEPXUrgRazsyr+nqkKLKX/FAH
         VP2fi8dhVxBD30xCvaYma3FNka4CSbBEnbLWjYnDscopIoD9zoKKflpZSCXRuh5wc2XO
         sjew==
X-Forwarded-Encrypted: i=1; AL+hErGNA5fFCekj27CgoJZKSTU6BXK7ms9RA0Kv1a+zjNDXFLz+7I6xfLvSP/7p7siX0Ep76pptZzXwbOV9WQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEw6PX2ucGaP1sgvAZ3e5n0JoMmFVoWnfXcypBlyiDgGuACFfJH
	cCiBo106a03jQ+5RkmvyE1omH4PVL1IWB6+rsNSKKySBiOzumKst8FJWKL43XCJpouywtnpy0JG
	R9Ob4noeGxJLb24tr7pQClIHEHXDXjVcQtZ4+0WG6XSETSZQfvXozPsiwm4QKW1qh5A==
X-Gm-Gg: AZFdTZcuc098oZ5NT/kYFkFjVa+d78WIuXofF2yVZSKeX8oAWvy0n3RktouXuNGuaiU
	OORZNH7e/qJFQsG+XWOlte/f25boU+Rv5NzVxixIA1Z1zuQwrVf1mNq5RNVAP/nuWJI5WZFukmA
	JV2Us4fJoaXxscdEXqId4MH3mT17zUQrfqdTpatISw5IrBVmpoksRC6n2NNjluKRSHKlv8zSWlA
	cKNiMthzI8UNldKwom3vtEOjVx0AEHBvXhVjs3pys72gQ9jE0PhRRrkrmOY54SBJznf9/1+geFi
	MsU1+7dGk/0f5wswrK6CWoRzzCvllZe8zTM6vNox+vum0+3Hwm+KlQFTQ5hD5rKOPA47hTxttX+
	6nIl4+Ed6I4uHBVuK3+MtkuWIjajA5BlROtonl909Kv/A4mGidzEqSruIv/9O1ARS4o+q2OU=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760295e0c.5.1796997957682;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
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
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tm0LX00SGOYuYdRLLgf7iqRWsC9C4z3U
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0I5RJFftfdFW
 fypVg800SUSFwv5kfQyDdpovBxjBHpWMqgwVs7GhUd92zkrGc0Li7xhIgQATwOxr6D/kvmTT1OI
 BpzTsyTqQFbEOXcdQmKGJjGLcCJkDybApY0F/Di99ogMkzlRR7GOFrFLTdLfdJUS64jQWk7iNtY
 6kgf7cxLa63aWPZzJ4jZcCx/i0ZfXft/2QzJotVUNXqAzSxbDCN4cbYQuGOZrYA5VFYSBI3rCaY
 7qI4JlrrL+6co9l537W7BK0lbRY1SbQLZZxA5JLcC/QE4ji9a04WOEq1GslOPDmnDZ7PP6gNGfT
 R66sFxWhWqpIlGJeAeNnPIFP7iFN8iNbEfLbfxoUbrFMd4cBD1zXbRlj2PbOZWnWpiqZw/zWdpV
 VBgp9ovwyyRlUQnsVaAHi5TRR41izg9roaLQSr+Wdd2BtE/blP8FXMUIS+Sjr8fCMG1SMAaMw4/
 23PzwWt0tO01QM8gp0Q==
X-Proofpoint-ORIG-GUID: tm0LX00SGOYuYdRLLgf7iqRWsC9C4z3U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0zB1TCjvLhK8
 5nlf4Y7h81EX8EHFHJKtNgyG7S53cLGtP5XNx2dQxqf8vkwP5gzAhNszf9kOzAk4IW2NxOowGNZ
 VFNR7iNy7SGg6IQSalWh573j2Mws4Zw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
