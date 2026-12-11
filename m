Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986704;
	b=j7cMkDvIkgC4M81pVqQQLiS7SqwqKS93Jsa5l6OhuOMMvCZMQZmp3PduXGl2P7NwXnFT
	 aVpU1+sbnXuTHI9C/NPUzZrsAEcHau+4LlzwXizYPaGBYV9N/jxEAHNZuoyj3lYnu1uKL
	 e80yDjLRhF8FPSLSPK0TeWDBeuracbX7w80i7eBem8idtagpaMzSDiYPJFb+n83iRpM3R
	 4Xxvaj33j/wEznP6duziU0MPZfOdNcgoljEa6zz4o34Q4sSEsA5/eaGJIVbMjCzege7FZ
	 3lOiLvj+8iLpgeKHWcjW5Vu+2vABNDoFAX58WHNqaYOmhqkfV0Ci0fwoKwUeP3j+gGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
	b=5amO8CuY+nWlx4bAxbafN4kjOomcEEs7skY+3tuE3e2c42a9JZ4WtNmA0JVHfgErQhgc
	 QLuXF1yTLk/zKqn3ZpplYFhkbZUDRNgM5o0C/LjPYJE4iL3R1hc+rcd7Nx9jXWngGwfUp
	 ugV6wojxrvfVf1nKfGJdwvEAuwQAoeoLhHE478liGUFPwXUl1z7Q9WrOYxgZwM5wcHHZN
	 ll+uQbOEFxERfbfwEv24i2Wqv9uf2BhArmrX0OaC/HzmqCHrFeGfgQVDDgCzCCRy3zF87
	 J0ai3nW5qN2RvjfJTbxw10TD08tN9sOIm2rVzu+pZ2xTUfxKXq0pbZ31+/3KhRDGCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A463606A327
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A463606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pgXx3513410
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=; b=Oy51CGFZOQnmfNKn
	4W+E27s2XxLl68Z2zGzeZbRy01zAhyt0uVlPwvUHMIHjLeXQZu50SQYRbzZKepbR
	xp68LiJzLCerfCB2ip+TjvbAe7RFrTrpArJIXecWl5BKxlQ2kcWxCLki5R0vsH/j
	/KRCiL7V0Q/hkwjIwlcM0RayrPoI8FeG5FX1U4RqN7X1JcNPgdTtGQLux/EpXf1k
	TWknEgPOsN9GaMG6EAGIi5b/UUIegYTYPDDTFaIvDeJqat0mjW6UnNZF0jqMiS2v
	/edAjXi3TbbIAYizPoKlKdt8y/aD5d5P7Z8+ddaLlOSz6u/BfleTKwfaoJa92KCO
	Fq8vpQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdayba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e105aaedso636106d6.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986702; x=1797591502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=hvrNh+NeTo1xtCTO4Nk/Fu2ThxHcemWtan1dFeAHDphcQQ/meO7leNDAb5pkb7TK5G
         S2GJUbYsSNeMEADVRMVZ1J6FvyqvGuSbr3TSyd3XNoMI+yfOb1HCZIgkrmG+oj5p148w
         UDa2GlBBClqFC3+WpQwlY7+eeSYleTpwoEK6JTkuLF1tH0X40Ytny5zbVMTBX/HgcIy9
         lxSgnmZbbXAvQ/a19CRXNGK5JbBHLKx6qcuDR0qxOTuDLDcVlck1E2GF43IE8LlasHp1
         fkjjJiu1oQZIiZqJiUyqMQsWP40Ao0VDGjxzQvfdEhuEpduNoaUTvp8f5ZSJ61niCySN
         bFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986702; x=1797591502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=css6+24XVM4OBbxIKgmNv96fnGPiSXKW/zsOsSIOMxjn5Gcfx7NwJRHUbunjMDRYH8
         mTktBBH0lbtIMDJVHY5zL5wBr7E7DE09ejuaxGx3hqCERGDGO0YtsWTM1/xglzcDnV/B
         P37T5bSyMViZj5FkMhE/5chMbsrFokAPE0kPxM3zuD9ENzRcsY8PkMUQ6HpEkyZ1Otrf
         /i3Y7J3jjSw7MhX06QvYUIo7rqu8AfFrX1KdDvOlNgGoFuAMrZ4vtthaLHxJZ4bDdsY8
         O3jXwE9M6ueBR968npxQDIe3T1+fJHmtOTWlvfiYEcyQ5Bz/xN+kUW2j0er6kge2QTPV
         fkbg==
X-Forwarded-Encrypted: i=1; AL+hErFoJ+b6Y+Gzj3wRyiCmKBncO5901bJ2vCERg7uxbJLenmVRIf6QUTEaO3OPDuWXAbPvxaMuJc+xS+HmMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWZybibidCC2vwqGI2DQOofJHugulAf+N/H2hPmPMVNgeqRqYU
	mqgDO+afus6wTrV7zKqD8nJF1BsAo5ZZyfV80glXHwDJPU/13KsMeuD5HWc4peenjvqUlu8lPES
	J9dVQYYPQ7OoSPgJRmpyZRB9R94MC0ZKB1zwH22CzpEY0gNBxDjvbMPFc2zsg51KNTw==
X-Gm-Gg: AZFdTZeKdbqY9AjRU/OIJIUhHp7aMZ+sxvXMAlCES4EPAzmLjglcyy8wwio4bp3AJQ+
	oPc+3s++fe17KhVBRFjLtQIyDr+QFBDOaSCkfDQAYVp4+3KDujMOpHZGfxaiqdY+MLawKe84GXN
	dY7IdiWlYWt6kj8fY7GoQ/QPTQ/DCGdkz8/udEdLuPIDkODbz41G1+YT9Gd2hC55RHuykZd6q+b
	t5Ul+zIYUqCxylfg1n0xEtHANVqnyryKQ9g5LO4ONXafQ7UsHQnY4orcN7qHPxdSf9+krPYvyev
	tpOfvlAyoqjDRnWpgqwV1btNhw34yqVgbrkPgD/AiBqRpsSmv9azI/HeSGGp1x+M25P67k9okkh
	BvS/qpLGZDMhAI54X+AfXcwpaItiyBG1/jXdn8asLIqDFdHq38csZvvEsFk9Rq4rVzEFVLzQ=
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398726d6.4.1796986701752;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398316d6.4.1796986701332;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab174esm68866066b.65.2026.12.11.02.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <891145b1-3048-4d17-acbb-d0adf85f2879@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:18 +0100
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
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: f3dTq3HbA7dUXAEGW2kDhvjFlgv-rdSK
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd74f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Z6aSvY0GZWINIaTATK4A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: f3dTq3HbA7dUXAEGW2kDhvjFlgv-rdSK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+0+djkoomnal
 OrU3O3Yvkuo3VHYVctelFTflXdZbOmFaQvVxlcT6gy4pmR+dKuZvZdCxYUy54dvlveGZ/LpQCE3
 Vz++Y8yBaRulHGuwgTop4TZK5wUtVoV+poDO5mFeiKMrHgSCGHmoDgEJXg3XEjcDk7HsZNPK3jq
 8IG5BtiPmnDiWC5gu0mVtY8wTvOOg3Iv/kJt33e0naDnfKGvlqoL223ngr3wbZo9e0N6E0mbl/C
 JKkhjSkFNVigADcrhH3apGJDfEhMIQdKloJdqym9cJddelouFaGG41EoL/DQUDMHrXXQ5/f4q5a
 6JHqUc6ycYnroS4b+jslyWnzJcPWq43BKSnyZdXIiXb5jQ6U7+YBf9u0sUz9WZY3X2XQSs7cTk3
 qzka3Uq22+TEbnGd/SIMDatRqV9JwYZKnrJhpug4MaT0FO2JAxnb3RanS+9fKxJ1wL3xn8+1nHn
 TvvBJiJiF9uboZXApIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7vgsTWUcc6vm
 7fYC/tZllc2hffgslnJh867nixfP+7XEQ39C3iQNIvKspGhpb49creed+MpQk9FkcSFMKVkIyMj
 KnjjkYG1BQ60yyzmEmlRE9N/97FzRd8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
> regulators it already describes, but their SPMI nodes stay disabled as
> in pm8550vs.dtsi, so their temperature alarms and the thermal zones
> that use them are not registered. Enable them, as the QRD does.
> 
> With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
> the pm8550vs-{c,d,e,g}-thermal zones report their temperature.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
