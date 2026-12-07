Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636881;
	b=QWAsdwE/XaAtkJwyv0UJVWpH/4wsOcEhUtpAQNL39cHwVr97LGpX3HIrsRidor5ntu6J
	 7tQWQ8OdaXvxdVpeO1mWdUlNa+BtNGjWjNni8ut1FFPJayjCUuMRhmPh5Dbqn9UvJUwyY
	 rTUt2UaHjMJa2V9MGXLv7dPD1Y0yHn1q+nwbNfsB2GIjJL4Gw5w3BsegLubPi+mYZwzSq
	 z3IfWrErUr9F7HD3Klllv78TM3ukU5HcFLGo0ryZLNLQp9EheMkvK/9z7hgP8lqhzEwkF
	 rokOHBn8C/hacV+0M7fEn7Is7fM+wru7UOf4Ly8DUJgLhkKQE6xtnD0Ghjr8ACayaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
	b=alFco7mLHSx527jo9nO/qNVK4qAY1RDlKvlVYpfB05mZeCZVr24yvquZc1MCiyL2EPsO
	 MO/NfeOERkBChycoOVswAmYuxQ/gL+KvoWdUJxIayJ/vY66gfrmJGufMAUCHWgsMa+XvN
	 cUEXhcSo/EGOtzvmgxI1sgfVTFADq/eTI4E5WB75GoUyexLoT8CD1i65MW1+Seq8J35Lp
	 rJGqqQNEut3YVJc6nYBRsR8ZgWXc6GXPWNMpVPP2ugrcKuR181TcecmRlTyZCWFw/M9wa
	 MWOTaNJzPAe+gVOKc5VQncje/nhI7p0XK4ktBymjMtNaN/7VPcGZtVxdLtnsGNKfEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m5Z2wuB/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A91606A321
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5Z2wuB/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jula904230
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=; b=m5Z2wuB/PDmXYKPZ
	7wehl2K7ROT6gSkdCAXiFuuaiXVnw700jIagoxdl2IgwMx+sWKyhT8TNHJxRnrPj
	48NbBczORPTIXfmatqmkSK7uxLMka+ojBPozy4qpX7DM22e5ToJEEC8ZzXX7uhmU
	hb1qa65C0SQcKp1eLQyQoMHkm1+SQ9kc4M2ha8+rkBlO70w4mNJW7Hv/bf2L0SNB
	5joFhsngtIvpwkeCXMe8EQkxIAxb2DgmDzU/SDDM5ZOv5R1aKe7rUvG7/v2Gzh9E
	ps0SxiOShdX/1jLUjBTcvp20+o+wAYXU4rIvRYFfrkdIKBVARMZtJQcEDi6MahR3
	oFbmJg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxvde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:47:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so70867185a.1
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636879; x=1797241679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=T3ifWONT+VXHepFvQ8Jr5wBUw5BygIHnBbRJJspbuqn689nwmGyOmnNdXsKVblDFIy
         MNi//OT8t2lk/x8rvtN6XZEP3LdiNDUhYH8HAgjBZ+j4bxCPK3xU1QhAl4NgUi8wzqz2
         IfuSOeRoVMX4DEfX5nwzIr/BUa8PVnWOrZMQ+pKO8QQNDDNI4YbWvtvegsXN3+Py2+qo
         IEvl6iM5esaj8eHCbdFJQrKzg+iOboPZ8c5JxxWXgEF5i6rjvKz4dBMieY4YotC80pqn
         9Wv9cBkj7/uthWYi57C1VP5S54UFS5sxNfWsF4nF0jo27gGFYS30WYhFB5Z6kFZF8Vr+
         +hdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636879; x=1797241679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=YZXM1oxPHR9eZvLtgzCABh/R/rCDUoi5PKN+ZU2tKBdiRd7H4KBmXvf+mzRXT7fRKe
         VelEcVBAskPoE/FaGDqxLuPVw5JxNyWVq4iNIr/JCRF0+mKmlnCmdizXWXI1wrwUDX5L
         eQuUZFl8+2yjRr39GzsGjFLtg33tJ+AkShDRo+tvebXE8GrcasQTZ4rVAK2Ojl1n6v44
         JpEWl8aTrPXadrVO+yNQHXVYvgZD9o8NqcEdJ+HKnr8d0UTzNIiWVJtCouDBRRQrW/zw
         B3gPJTGRaZ/xhYuwZ0T6ApyBpuahoD7aaDoFlt10zYT1YLUhgY/e2gD3Szwx/Xzel9Ne
         6IpA==
X-Forwarded-Encrypted: i=1; AL+hErENU09rbe8r7QHCXhSnek4QikWjGTiQtA+6urcAQlpUtZTie+gQkgLfnKEAfBQ4BzBa+CCANFx0LC9E9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8cFYLJDOLsKN3qdoU6VZdCOOK2QNrHWE2MiJHhz+iI0u9xwBml
	FSjVTVkUYCTQRu7irZOCoNBNi+eiXqKacfoW9QQITjHgy//38YlhOKrLs45ttBpToVwdAWNHAeQ
	k/elJO1IelN+RJb+fJQXLr9ekJ98Pp5MXAImOM3oU2u0uddWTPSKi0QFfxQNej0Tu5g==
X-Gm-Gg: AZFdTZfciltsyL6Tx83/3J9daLCQuQcfmm+FBTpiwTmK0MrGv6T8z4A+N3sPkec2SX5
	6QQZ+rlgrAIkjrtP1c0Htq5ZZEjnpcFFI/8W4UaVGCBrMEIurgjGfcM3IuNeNIdvozKA3NsJRXL
	Ah2j+x8ymot+bvyeA7xjsW+cC/p8SLUdbHDvsAgqol9MWRt5vQo2jIsfqNqqrCeoGzlgGrJqdEk
	7rZSQxuoSOkgGfEqGGVyduGSXdXjHX0ysRr/DG88tPhIqOGDuYwINHKxgO4561ZgSCCPZd5f/qT
	XpZ3tIV9BIk9KdbvOwISMfdzZravzLCOD6KoGGQrBLtPogd6ixpq30hEwcVAPMAg+hdRVKlUGlL
	cnOqkEUruiElkPlQTzSRirr2gqMbEYi4BDNdCdiPVduAxh+RW8K+aDImgH0CCj21j8sTfDw==
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261991cf.4.1796636878847;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261751cf.4.1796636878417;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b684145sm407138766b.64.2026.12.07.01.47.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:47:57 -0800 (PST)
Message-ID: <20538cac-3176-4565-aeb7-d192a0bba5a9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:47:54 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
 <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ro_mBkYGgB3_1HhO-NdlR46Mu_Vih3Tp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX1M4YL6T/nSO8
 17pIqdBQMMb2OhfY+3Xa7eDqxBZq1V5ezX+vtO8sNKd+s734oJulPjkA3/fkrKCGokYEIqTaCTw
 Tu2mYyKuSrgUto3BTNiTMlLfWW6E3iLKqXRdh6lLJZIeCO9qp2nAYQgOABNT67YWZdaVyMZCWeV
 2o7ho0BzlY1+BFZwu+f+BOj6dpin9J6fE9bmhEaGJw/BnJFaaSuCY1vtqLYaXBjY0E6Ds6uruOd
 8Ypzjtp9xxvcA9GnBy+YDKu+xdjRZ4H9lrw2cFA/Rk2rDPqkx82PRoVTklvXdrMXv0tQJsSReB+
 HJOw08PmsMYpy2Jz+jRK0nuDDzcLKoSS+QYvn2d9oK3csi+bNitQNjydnBAei58vJ1w3xiKy5Oc
 uUejfDPbkRgCP1PCaNoydYKxv9H/TgsCf02dUjPnibiRDIlcHbSNjXGkccV7ajZtVfI4JtsQviv
 K1d9R3RwyeI/g86mv8A==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1680cf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rTznA8Z9N9hAOBmjs0sA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Ro_mBkYGgB3_1HhO-NdlR46Mu_Vih3Tp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX7iFUAMckkUHe
 bba/HIcgjWA/qwcg7yQSuieX2+mcn2NiUg82HV4WEU3oDURy6sL6EBQbqMhBuyEpPuBK+eY+8x5
 vt0GzzcEaB5+zkuRrHVDQsJNl3oSgGA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070028

On 12/7/26 10:44 AM, Konrad Dybcio wrote:
> On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
>> From: David Heidelberg <david@ixit.cz>
>>
>> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
>> reads the SoC platform type, subtype and revision from the first
>> vendor-reserved SMEM item (item 134) when it boots, and refuses to
>> come up unless the application processor has filled it in.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

We may use a wmb() after the copy

Konrad
