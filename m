Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326565;
	b=MVTQqbGTEPfjCSDM4q/UzmrBauTAULPY/mUnR/sTAlqPyZqWnSeCmnPOIuCMAl1hMm9h
	 J7Rwo9xFwaVl6Y24BZoYflP+2zhhy3mO4fbkmPsHNCOWZIFXV8h/ujwYP/rCK8wtt6Ln4
	 wGhwKCOAF3cZBI5XqxPSJNwfqLUZeliyKB30WEXzYhr87FIeAReLDU2PV9cEs9th0Prdl
	 q4nkiMwJdpBabvMiHIznypfSCunjWSuchozbPzfYs/2UCBO44/DoWN55nuCvn2urBLvfS
	 QpW8VHNzagPnHj+ov00qnFedInNLy8HZGRCUZeDhdUo39GksYrayoVoANKLdqWGPngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=EcMwGG5RArpr/AmR0+S4YE9fx3DuXQjykxoAE57hmuhBBPWjbZXxikGL2Ytni7/CXQHi
	 R9Re7Igvc14ndSQc6QOBhknGQ8LKfWgGsJAi01WmRTywvmJsceDE5F2FCeBhajRHQXHwW
	 aVbV5nxwPErU70qGdqswleaaRnHIxn9vrQae49dWP6Vz87U8ij7cmjYAoGVviEfAP9lej
	 msNxIeDVtKPEuocxYWpZX+2pQp4+Lv75EswRIKKqYZWj/SP7BjI792KOELTmgzHqSevgS
	 RE7vqoWREyVYtcBD8axJ5vbM3dzlNv/Dl/QobrbdDr3G41vWpb1he5vKkb/7WjRgzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57468606A326
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57468606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuDF3917746
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrf3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso11061585a.1
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=PCEh1LluY0z8OfwYpxdoJW9p6xfbWHzW7f+M4DP4rJkQ4mGrEmFe4WZVziT5BqN4Y9
         x4ppSB23VfXh1P6tJ2aBaRhah0XrnPdPxsdl2xbIP5l2JuNQpqGXecCFhEKPIOy7DL48
         vVrh7i/ZFKzeYktVGHT8VIUBHDhgTGVboreYpHKXOnsoEC9KDQAUeW4f3nuXW5feKORH
         FU8Yzx03yq9Fvytwpi4OVhOr3z/yhBZk2JpH5kkXYcxjnPcfoDgL28jOKvhSjqqqtZIa
         0QoToE8ye5bsuPZSePRWTTT6lYH3OQVzAYVxSs5PReJGDmQH62LywFI2gnuvCzRJmLTo
         LxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=GOSsgKh/H4lJz+N/GrPxmCrgf/ZaA5WebeQF7lsmoPwYuenKoHugvNy2MhK++Bl8QN
         +NsPSqz+7Dw/ANzN9tCLblHPpOewyGLq7eds9xmhikg4PJUgJt4ZE/42TJ9xgvWOzQI6
         NEEXZWXXllT581DmpLTqM0WVr0xXWfp5LwPAga3TkUcbOCUOrggGySeKubP40riXhpr1
         CqaQPQm1Lbi7YrhfOY0FjK9UtAAGWOlQlHQxtXf+QBH9kZL69AAyYLRJYr7K66vKh266
         BIrW1z6Y2NV0bvMGgXjwBIqwIGC5AFdz0q9Vvq2gHI4ezJxwJ+t57vfzUS3+NjIUu8Hm
         Ys9g==
X-Forwarded-Encrypted: i=1; AL+hErETEG/Vofwuyzj2n44/H92TBpjXxyLDr/AWXmuyDw6V31iRUniR/9BKI9sRjHvIPSyCaibl9MN53YBkbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9nyO18cBDUg2jMOcXXXjssMAKXEJZU+bx3sGtnhBeqjON0MNMN
	PC51QCBaHHLWsUHXrPST+kwQjfg8g9zKq/EnVsaYRz13z0FmpShYfWiiLJFuiWNW2ek6+ncgGvC
	iIGRx3gkmyGsbPuEeuvQI6utMs5GviPIg0UjSaiVTUly7ipgWsPRD85SMsAVAJxQdbA==
X-Gm-Gg: AZFdTZdVFvxaoc3iVmTSq/yr0z7HCA8Rf5DA/jmW04EiT039QtBVa25YGezwxcMbJF2
	2hBb5OoQSMYWE+Ausj+Zv5TbKrzwT4NEESoP3rhth6z1VfA6S2mHl0jUwXorMx3dL1Gem9KrC0K
	NnvRaHURxQL8/tOb+9YqQJ4HLlYmIMjB9+alhX7n8AyXc4OzbPKP5oG7UMo2Wn5QCeBmXOP7oq4
	7oQV0rf3kU4PWrJjk+hIShaiUaazE3C4tHOKz92o+JzaeTkMBq3Pi2DIEZmNyCIMAyLreaZf72k
	zbrDKRM6g6cw9sllGcc1T3cqcgD2R7mODdrRWyUqjkoViq3QdGQGzIEWGXB4a77itiPUI3H/mLs
	1TU6Sld4aWSO0EStOYy7LvT0N0XLBtkt5ZqkrReFlBoxiH5FygxrpEF3cvUNsxRr7v8Vj0P8=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256141285a.0.1797326562579;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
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
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jEQlNmNsUhl-2rIrK1Jsp9WHfsLCi1-s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXzqRHHAkQgpFU
 +WgKQczQyVfbAg54khY7cplLXFqrHdDfP5vlNQS1rzdUWYP9rOQQiSeN+phvA9LAsG04IeyxaIL
 s4LImW937RJdoZEM39jPuvhrabcpSbA=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX//QjvHBUSmhg
 eYelEbW9fSuUAwbSeFJ4F/jbhKk+vb9z2MbN6mtK0YPcHLYCKgr2AN0dwUl/yN2lS1FdP5ubmDn
 s9TxPLVAsW2yqCUcmMq6ReM4Hemu/7CbuHM1WISvtw3lh621jk6Ty4s5yGXyY2MDHLog2iACXK8
 6k/W8aKFfHqQxQcbfcdqBFqVLC10Vvb65WPDK/Q+c5Z1+C3sZGEktBZKKYQ3Wjdx1lvKScRXh6L
 XjeXhcDykMZ6Ukb5y9hYB3zFgP5YI7Em7Jn6VUAV6J0qCVqZOXPP8rt39oiO100zuL7FVZzg9Y7
 rL8VyHdtlIbHKzJz8pqlLbtxaPPxRymD/suuAzn0DyDAldFt4i/RZh2/d33WlCvv8XxIK2LQJrS
 fuF2wq8QV5TNxBENrqop86EVXEEjt1Wz8csypNBlGmN+ArxXEH+0uMaFTBti+SvEgdXNpU+dxjQ
 5LPBPVVZLgHBK9jZG8Q==
X-Proofpoint-ORIG-GUID: jEQlNmNsUhl-2rIrK1Jsp9WHfsLCi1-s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
