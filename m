Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326797;
	b=LD1bv0GjQag3HrVy/TzWPWQVjvKHhTbgSTtUwT8VfpjLhRvVngrt2UockeBneY1NuQ1E
	 R0XFMRlp/MOy4XuDlNCkoPPXwU4RB79+EY+vF/PDI4wzqz8pajOJDUWLUNDtuZe4SUxA2
	 sxxjX/AhUquIGII+mBaKJgdAEQsMHt36N0zIAv8MhcjJEYX+i9abd96IB+nUrRpQLVeIB
	 5avJLG1G15Zp0hIqNlKS2fRK5n9NlWylz7z6WtvWZt5kRMvF8MQtND9JErC/j5kWYOEmg
	 zBgUJF1gWVguRaAM7oaBX0Py3aTWL23My/5HlZ5pCGQe0k6vdoUb0otwz3p8f9dal6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
	b=grN0D2aslgkGpmTSusUG9LFw8zC2j3llkHmtm4EehDOy0tZaZbDiNyOubRvQo00k2MvI
	 WyOcGaHZlgqB/KzNikD05TbUEi5VJ5CdN7gMZOFxI9AHtjIfNH3TXAaujLEoKfXuFSQsI
	 iBOJ/vGJIgDrjGZNKDN/Himls9lBQUodgnRCHnaYdqrDxH3Gpa0BHugpaQzw7jOlkfp4n
	 EA2tTPNkG1D8txvKMq++enDTTn+bm/cAq8TqeMmjrkM8BBByP/GwsXs0g7J3etuEexsOJ
	 dD9hmBOQkXMiRhzrRXNLBXbWV8L2KvnaAZqhS8dD9ffMdbRI8GGUzwtAJnsBTo0Glrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDMRH/VY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BC8606A321
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BC8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDMRH/VY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95ETM2762996
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=; b=bDMRH/VYfbggJcn7
	3DDLKBI49C8NJ/FLRrnn4NW5hlXoW+gddi+SzoiaD/XhYUWt9QMx7iT49LxLMz5v
	fslAy48cmhI+8+M8TvwxrbxvUI3WmLzOhDFsOO5ePOgvbXbiqOsAbEeS338FqF+R
	bKmummVcOxVBnDWt+fADX0uafgMMlz1xsmBN4T1tZK/OhwCE1ppVRNVuiJlnK92h
	b2TypTcYSwRjrYiCHo6pZxzvoHfHWvJ9Yv9iN1NZfAgCyaYhx0VPTN/Ulq4Ydm5n
	kq1WDartbvtR7WbuKZTYIsCtF+yorkIeluwtGYHi72AMtZ5VH2BvUoYqHzzfVMx3
	KsLUag==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5safp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so676851cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326796; x=1797931596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=EmagzuPyrEni8KExBZvq0NY8HGSqmoNiqqeCO/0sJbXVwjwjKzh6lAnSnhS38XX7o7
         JuBra3uMwRk0Di+iLiIc6UbwcO45QKe0umMVyUHD/yOWqYXehCLG7IeQv7/tN8k5FtIZ
         t9//IghbwO1LdOvbLDZ9yY2fybI5C2zFCRXISlRP4oSmWCGoqNfsyQ/sY5LrelgSY9sh
         FXYe6e+wMXMJSs8nwmNtA5g26wEYK8rjnczxbQQ1WXluhzATAg2PGQqAfCb3V4XTpfet
         b6tCvskO+016g+NbLQ0A90O/Te0uKFZfJc1CWpNdDo16368z5Vh0sBcxndFUTGnxhtA5
         kXog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326796; x=1797931596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=qB6J5MoWZdA/xWA5/dfi8U1fg2M2Y6FrJq4fWoPcyLBj0qWo5Lep9u6hpxunxEFJ+w
         jtlC6Xr892n5lDS4DQaA1/lslYcCkelSQNkJBIUBfcopLgRcHrJSEzzyMPPRq4iFbfnT
         wbpKMkmMomlKocAepye1hBhKYB5eq+E8ppOzSIv6RmmZlaq27JMfgYIm5rF8zghFCClB
         wWv/b61dTlUz0wIeU165dr2MF+pfW2krz8zzoSeetckCdG7BjvI6Tc7MO+piZAYXaRSC
         PJSJoZMBcE8/k4S5ukPixkWKoIxZIO+BHMt8DZzEwzdQRI/jgWXF2BI3jp4GIE5dFfjS
         qY+A==
X-Forwarded-Encrypted: i=1; AL+hErFOc7t4XWMmGIqVell7paa0Nn8eLk+kEv5nygYXitl0w+31bhYDnOphA4ntdZSflxhxZMGFkGJq6i74Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z92AT2llIsLntoppkcZZdomRykLBqnDdsVBOEFSTyuai+LZrQoT
	2r/peinFQvpjaDP0xuhTU5XSmkvFspK0vO5LK1KIpXQ6bsiee9s9phqecnKHxRccaI8KTSd92uV
	az+I4zOF3QFLh2QpVj6Opz9C8CQP7Y7e7BsLOjNh8rdk9V71oPn02QF1w5T4sPbCG9g==
X-Gm-Gg: AZFdTZdsGzhvyMvm0JesGw+dPNMeyrjgOq0wbMZqjwJMQQYCT5Jq5/veUeBnPgAegNU
	0LHbNHRkqcHo65sjxWpVuxEh3vGIz2f/V4cSVtK73wOjxF9CQH/3xDakHcuS4gVOHoexfeZNP2a
	P9xeqB93Yhj3fkY6Bs5EhgSVQegTAsEREBNhWt5GU2b7tOGCuzlQiuwxvuJ6Nc+ukgphTHTCkCV
	QlMMu8k1REHgyVNnUOXhoUNxys+ZRZlGdCe6VDxIhdwDjKO0X1vULt16eK9AEn2xkkOpTnlUbnY
	pC8BcOyefbcxllHr5UvSYmFMGTRFiZox2HfB1P84+eqs4291KKcn3zJhqA1BWROmSaKTBLOAa6m
	3tCzmuNYXSylkErTJJWmn4hCHEs5yg2TpUmrEnvV1/4ADHTJbu5+V8JSRHwyKDl7XPnhb8Xk=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695491cf.4.1797326795782;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695241cf.4.1797326795274;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm35847666b.34.2026.12.15.01.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:34 -0800 (PST)
Message-ID: <d6fa30f8-8e0f-4385-a7cc-0b3891c991fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:31 +0100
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
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/l+T4OAAOhe8
 Qu+aqfdUBz8nqhemqoeKVKWfLkLsehrbVS9yvIzlVHWD3sHhDfC0EmoGXg3GiXpcWkt8ei55UpO
 tG22oHfNT9PNWknVt0GdXwKzJsz746Q=
X-Proofpoint-GUID: uSScsnGFJcB0FrJICR-UEYhcWOtIjOND
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2107cc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=TriXAu4JL0vduCoyu00A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: uSScsnGFJcB0FrJICR-UEYhcWOtIjOND
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/PbtXVtbRUkx
 rlP8GwTLfqUQwdCxbr3yfgSDA1lYQpGsmzFlR12K0Ul12iiD9xIdZBWgypTvS9oMmg0s9MBa8Y/
 t/MSdOkm0bxBKTw6Pa7ujMpOjyoPUviGYy+xrZ4AVdn6DX47DQXjTZ8HO7a0gW3DZERQZKp1meU
 vC0DGpu56M2u5bQPhAHGw0+VLkNTW204rn8s7Q0x1+tvAZSylEV2Rt0Acc1ZmLaFSTBPn9guv9O
 5UPiwCPdwjJ+zp5YTGxBSdsZXzH7TqdJacWgGxLbCymtjxk51JJjjwiiVMU37r+Tz34293ppsmW
 5sXulRuU08190keZVrBKnUmZg0Ks7hFdMQe8mCETsP6bGGpTMeXl7/fv1UWwCsoiUuCCn0XwlcY
 SHXixZjgwzk89kpgaoaBba8fE8sSeM9p4L2d1euwZhWUXUrB5BU1dHWpVjSHuGT2vdhj7EFH0g3
 5xWqyGc2JVgqjijiD/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
> a secondary fuel gauge, mostly for purposes of Qualcomm charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
