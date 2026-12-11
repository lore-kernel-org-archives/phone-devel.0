Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000697;
	b=ZcNMNUD3kGZH29p/BJ6HksJTzVe8sep2ZinSCOhw1+F0f6mvnFUa5vi7VauLbeyFaEFd
	 L+/hYK4+KnDwm2Q1DeCU11ptQ+TuVSnqWCvzVDK+pfQZaNAtQDGMUu6PsuQ0PMVlmmaeb
	 YnLVlHq/KDJQYsAig0xmoSbA7qgpZICINksolfPkORk8z0ZRYqOcpBV0rT+rb5Z0w7R3o
	 HJVU9UqqqyDd+YJdrbDQvH0w+rZGQtQe3roPNQYx87l+voTku0BM2bcMU/k01UXwkzPov
	 6EUxFBtN+moqPO76iT0UD+aQjqEhw64RPnahbwrlVVvoz7ovoGqi8DAy/klS+3ReKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
	b=BzHtFUVzXq5rlltro847dO2hZtLWXJJ5ZPfw8mhk6lvOnENW4y1fWWSs0x+37nZDIRHj
	 g8sWihtagBQOv1d6gz6TfULm9Wou8M1Ru7GlRZdzCSP5T9uJBF5PltltFSQnUF/hTMlfs
	 qcc5Bn0ft5oh+mp97assgGWBDadWkBwB6DxtmsIDfvvU7MO86RReBA0tSXIUxJsGZcLP3
	 ZWIgBATloReMGj1xvoQXrcM7XcjWqQeo5ViZRcNGAvSCoQ/5ix7H4YiUwrYmet8Iz9J9+
	 SQ1IU87tHlOCxsORq5d00f6VCyaOu57VKRiquZ+2FIzCscS/ASoCB2NCbd61qEnop0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C032D606A32E
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C032D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCsi074224
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=; b=QLdqNSYgKCmZgsuh
	3NsehKZ/STLTjdZvrcAsC5Sgq27/PHeSRM/PK8gAS5eVHLVsIcQ+jdw4PbS7QezQ
	euEsW+IxNeIA+ZbTcMXd9u9KvMWFz5DOuz4exPV1+C9s+bYuerTgGGEsFQyg6ekc
	dmzyY9hOzKwESOjYYuXIgm1q8vRSVubbr3PAGK/Cs0ZMGGb82c/bD+As6fk85vLQ
	B4tdP/euJokEGJhoF3HqcjyrL792iKfu/mYZiFqsmHsAEt99lNqMCDJ6+iQIfVre
	8sSSpi9FvH+X+awLKVd/LnwIVi0hjHr2wQDKoknd+p4Ul5e2ZmjmXWoXPz5Poc+s
	BbhFjQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91rc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a82728c30so5808285a.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000694; x=1797605494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=RM1J7N4ry9sF3nXxgWw1VNraUTR6txpziLO8RpTHhy1EV6FUqT/NC/tKfQrdqAgRTM
         klLEah8lHjcj1lxbZm4K7WRiH+bo0W/a4T0266Xp5JlUxEE59sdq1LtgEdKFFpbvRKNK
         IrCgcBavZJZ51PVlDfhXYdEDlssmOhAENOj6OO0Vo5hKEiKahIhlAycnDjvtLLG4fB9s
         HPftRx9cXK7jTRG/9ztvgrIxMOFYpTPfwTH+PnSApGaK+Z/73LEmEWuVbjLU0yPon6uT
         lttUflyBoAKYQL2Ekt1evUuhK/vhgchwSCCEBvXA5h9Qo5V5mnNVGpw8i0L3kwK97rlD
         HxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000694; x=1797605494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=fHI/iToCU5Ko4jIJ3a3LMyC37qKRIKEGr7us4XmAV3WEHTxCRCIU8rPxKNQGrskh6P
         HsM7GEf3+4OZ3+Nq2zDtZmRR67w9rgdcJkuL0e3xMswmn5NYH/FxG5MDTZjswC5gDLzF
         kUvf/2NwVGIJzscjfZJ/n0Vgs1KIRbkyuDfLD6DI0EsA2xtpb5Vw1HboMQ+8p6pNnkf/
         iytkdiAesGUGSr1NOIWYQrOmRz33gjt2X4x85TdnUKiZi53hqO86XaG7iZJh9pOcv4L3
         BERV3hBaG3IqnMZR4FZ8n6aPLZNmuT9cUFUeK2+d6ei3BtLbhLKN0hbvZMtbyDoeE4DH
         ffVA==
X-Forwarded-Encrypted: i=1; AL+hErEFNNvd+UZSDrpPFBTXzB+e58GZYjVo3YRSKeaQC5d7Xz5MygDWFxSzBzbhZLIkbrVTA8NbvkQWCpnwsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zDVEZZ9o2hrK7llUCclVZmF6/bzkSpl8jwLzINL8153dKjYy+
	gu1SyRsQI8GykD5cGpPZhM3h8LH6/9YfSLCp1GeMukzzR6fi51eypgOPC6Jo2X0FOm3ofsV8Kkq
	d0cyNgYkbCP4RpXemI/Pfl9MonCNGFVH0zLN89H6rAe2r4ZQHRqUaLTk1LGtnpl0UPA==
X-Gm-Gg: AZFdTZduGHjYoTCeGH7rQGDxt076w7A6B1fixGDcMKMA1VnajKjW8wojcQK4vJrtQT9
	mOMYZJgQbLDzK/eGzAKnu4IBQG79q+KQLLKoVYXH+ohewXxzuFC6OxvRIsaqR2n9fRz7E5mthof
	wRCN+djUp+F5/brAnyXsZ5zKl/FK2piAs4tTUh14aWAS/zs0uugTwYbLfTmYxxQGzpjFancJ5jH
	BwdlZWosTyMkTdwmvT+TPN4ugqx6g0H1Rl8urrFFWVCkmMehhOA2xo6uJwcReLSwaJSH0oKryni
	U4551nN8oAnsvuWzNqwSU5cD+7PYHI90cfcvmH6a177duTXZMgn+/0qqMbs7unsN0hV/WuRqVDw
	wOsI8wTFBCk/fGs0XQRRpasuCi80iJcYkPU3I7SzqEsueLZBqxRo138L1xEhisThl4Q4IOWk=
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356616085a.6.1797000694333;
        Fri, 11 Dec 2026 06:51:34 -0800 (PST)
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356611185a.6.1797000693823;
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda2fedsm840663a12.7.2026.12.11.06.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Message-ID: <f2362350-cead-4289-9a6a-80a1392c5ada@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:51:29 +0100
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
Subject: Re: [PATCH v3 01/12] regulator: dt-bindings: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX97hNsb8mFoTC
 0EETo46e9TzBK7xPkieiBTea3W0jFuClUxqTe311XzYiVvB7VPXjoT6lIv54/G5n23XQOBEsghg
 1cryjV0KTLXUdsLMCIPsGm4IovJBxG8=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0df7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=gOHhlT8vcA56tdrtdkkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: qVJxOhjZ2rexyoXUdv2rLY-DD7Xe65pH
X-Proofpoint-ORIG-GUID: qVJxOhjZ2rexyoXUdv2rLY-DD7Xe65pH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX9EpWzjk25jEJ
 K8nj+o0rGbq9Wm5M8TVzA9eSKiNcN7k41GFbTM+PzqitTCJi9+6XQjBx2BbljgU+lq6OQjFPweQ
 NnuQGyUkClvLOEEP/hCtqNAtCPVmRdJotI/HoVbzurS21vnbtDlH727CC4vR/VZVNuNpEzB7YnP
 tNUdIxgVN6+ptYp61gvBI6ZWKd7oBpa0FslZDYzKLQik1Tkj/cIrAOQdm2556Pt8doyLc1rzbps
 7b0QvrXSccWBVtPoExFUt5SonL5fDDibnuXtO1aEXn//cJjxnw807gLzzXfCR0xmHaa3RMfzs7Z
 oIzH4FYBnxevp4X9KypaIOB/nQpLZMjrp2IGhPTS7PMSInOSn0UuN0V1kc10Pvpum/HwX9gjVNY
 8mPwdetAOjk+SGnyBeUwSzu+w9BTt0+lgVvMGYSI23NiOwy24nxr65QAtIZTdEMiarv7llf1aCL
 lPwWZRG4qhaarqIQvAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The VBUS register block on the PMI8998 and PM660 PMIC shares the design.
> Define corresponding compatible string, having the
> qcom,pmi8998-vbus-reg as a fallback.
> 
> As a part of the definition properly define existing chips using
> min/max/multipleOf properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../regulator/qcom,usb-vbus-regulator.yaml         | 56 ++++++++++++++++++++--
>  1 file changed, 52 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> index 024b34d0eb1a6..7e984ab9a1474 100644
> --- a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> +++ b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> @@ -9,35 +9,38 @@ title: The Qualcomm PMIC VBUS output regulator driver
>  maintainers:
>    - Wesley Cheng <quic_wcheng@quicinc.com>
>  
>  description: |
>    This regulator driver controls the VBUS output by the Qualcomm PMIC.  This
>    regulator will be enabled in situations where the device is required to
>    provide power to the connected peripheral.
>  
> -  The pm8150b variant uses an OTG current-limit selector, supporting limits
> -  of 500 mA, 1000 mA, 1500 mA, 2000 mA, 2500 mA and 3000 mA.
> +  The pm8150b and pmi8998 variant uses an OTG current-limit selector.
>  
>    The pm4125 variant uses a different register layout with a 2-bit VBOOST
> -  voltage selector supporting output voltages of 4.25 V, 4.5 V, 4.75 V
> -  and 5.0 V.
> +  voltage selector.
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
>            - qcom,pm8150b-vbus-reg
>            - qcom,pm4125-vbus-reg
> +          - qcom,pmi8998-vbus-reg
>        - items:
>            - enum:
>                - qcom,pm6150-vbus-reg
>                - qcom,pm7250b-vbus-reg
>                - qcom,pmi632-vbus-reg
>            - const: qcom,pm8150b-vbus-reg
> +      - items:
> +          - enum:
> +              - qcom,pm660-vbus-reg
> +          - const: qcom,pmi8998-vbus-reg

PM660 has some more features and lacks the FLASH_MITIGATION register
that is found on pmi8998. But I guess it's merged now and the removal
is not that big of a deal since we'll probably lean on some phandle
reference to the flash-led controller to use it

Konrad
