Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861570;
	b=Xn9/dxKS5LLGR+iGf3zlXbOh3+PEXCCJtKdOIEcBTV70lHPfFphOt3oC7kdLta1IwlV/
	 eKcppMPTqHMjeb0IqgKhlywkyuIY8euh+f0MdCGGbt4JWvGKt6hrM0kJpkfAZ0vHb48j7
	 rqtg3Dk2f4OjAZAwmY9b2bgd8JTWCW9JghZyluPvPhbZ9g42KrJnjoJKiFFBPCzJZd92S
	 zqWa86NaQ92mHXbfgYV1e0d6F/AzSvNWULq6rbM0MMVqWDLFeD/aH5/BMoIM71exxnrjm
	 2an6tmAnPYf/5u24Rps8KDITfU/C8o3o2Rb/CAhVQgZq+ajD2QIOw3NWdUwUsEuxJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
	b=DsCQa8sqJ+fETdnZzuZi6NCBK77GkQczov+vFDltxQvjnjGjNtaY+GRhVxvLS03FsN5h
	 zvsXxFKIJSBQIN0/oeBf8ffYp5D/7i144c3nwisY98yjPSJHx5rxbN2l1y3RkUsVDKzad
	 1o8gXSsln8oheezXjorKSlfqPOf8RSCSgH7S+sGfSA5Uo0Nlwu+HBp/KgjCs4teXRw7uN
	 hXTINcBn8hB/rxKSzHm7nxRvp1QMHldqxdvAtwThIdMkYkqtBjNM8wWEsimKo//zeVcnI
	 5QGAymeg8tCPoxRbNprOYHcDnovOHk4vk8HM3Hri+y/MbEttVo2tyHjXJxes5PVtDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WE2MK1E6;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D077D606A334
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D077D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WE2MK1E6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso5518550a12.2
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797861567; x=1798466367; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=WE2MK1E6eck03VcMUVce2Hgep4fkQeQHLQivmfEYvMe4Tf8/cebDYR5m/ifG32dGoe
         8bYs+NW9vlnIoFx7N7ZUZgynAtwy8EyRABPmqmV6L3t+Cz2pXZa7Z6eTOuybxHo1V1zr
         IieQ9AXiAMRm/srWFKDZmyuZsZmf8C2b/FrN7xotcsp7V5LrO91nqpcKDwcjF/VX5bik
         xUD8t1lRTZ3eqFOPVQkb2SMEIc6hqbWmC722K5gqCBn2nScq+/RItuafT1jaqg0QrB+M
         Mldw6bUrpYrAqqPRLWumYY3rlWSdvjBXOwSgZxX7zKW5vbKybl4Q/U2raxa6SjblGe80
         A4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861567; x=1798466367;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=S2lCgh7zzOiIBJ8MhDYm3ZBhFN74k8B9xlDrCvMp9nH/W0nh83Cr/noVsZTzu+I1j9
         zCFHAyHm/UK6QYQGvZMPkkQRGg4hSI/g7l6q6Tg2zv8WXo/J23NTuUjExzORcLS95vr1
         jaRet5g576YZ0Qm+AZLV3NB7FCVTkB2E1py34YiZLHtcRqOLTfwuLg7IF7vt3QjU9Y8E
         rGpdgbfzg4LEL9S4M0xAb/LInDTa5SdCmYE9ZwFiyWTzzE9bhm8jXg1rM+0NexRZaWMV
         ENv0qqMrUQoDcN67i/unV8Ear1UWKm1BkTKZfKstMQSc7WIBAX7pWLgnk+eg1FnCoUlo
         RCNA==
X-Forwarded-Encrypted: i=1; AL+hErHA4vk73ncwbkgY7BDE3UZ1+sj9TdD6JwRtdvf+ZjuqN5eSY7df8B7kPpDTIgE9QVFnVTSfJla0KzEmYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4CttPPqgQ1hMu9p2Rg9za531S+bptnHlTtMgKzt2T6887UsMH
	syjepNGnF0VVsTNFoDP13g0A1qNuenoHji6R0UGSx39W+x+TJSntxoJg31JCRPq3ZjQ=
X-Gm-Gg: AZFdTZdTF/KBe5vKAxu+KCD47uztD4tgNPLoVEMKShbyAFSCb/WsYjF+PkMNlh83Qvg
	fuMdfiR73suDO+v3GforrdybNrhYYw1V85Xkn3Dzi3p8rc+a0LC/lHWWuzSfsr1QZEy7LgTIeu1
	7es1/Fxejz8bPk+qSxgljYLLeigxtVjcuK9E0Psh+akXWMmlcuxKYwKUd927UWK4m+WtqXh2B5P
	kf3ctwHc5xTI9rABvACC06sAlfEuxX6jhEnna4H+MmQ7wDNn1v5ArKZocs1idbFrwA20hqz0uvv
	BXIZ2ZUjtEw0ArzEU012D4nqnrnRK9QW1lHB1i2Tl3HHaIRR0yG1CCG3+pQHth98UomEKZvQ9sz
	/3UYFtk5R2ZQheavfOEZj+tC8FH9DlOONm/d3QyY0DTtjfkGQJhbtBOf7mTPzbyRyV1J208omTm
	7IYcBPlXoJCNsxvwbpZR47YcNo2bboNrR5pCnnZefAQmuTFIOexd2tveqVRoVPLGb479utUd5Zj
	IBJVHSoLmYVyW7m9oCoyqwb3dPs690XmII64oHNrRS6CUQJxu01QIP9OM+QjUvj5RnpCPd+oGlG
	ofEWSLtAqClG2Wu1NbY/me37gSm95G9K15d0zFNteqR8tZuVNbns0cb7tS0EZKdXXgJefQY+oIB
	fPiJi6XaxmS+UxJzhMbI=
X-Received: by 2002:a05:6402:52d8:b0:6d2:3db4:130e with SMTP id 4fb4d7f45d1cf-6d23db470a0mr223172a12.20.1797861567182;
        Mon, 21 Dec 2026 05:59:27 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm1797648a12.11.2026.12.21.05.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:59:26 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:59:26 +0100
Message-Id: <DNQGQHK24WB1.1R5DIY5NPPJLQ@fairphone.com>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
 <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
In-Reply-To: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>

On Mon Dec 21, 2026 at 2:54 PM CET, Konrad Dybcio wrote:
> On 12/21/26 2:03 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (spec=
ial
>>>>>> function 2).
>>>>>>
>>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>>> ---
>>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>>  1 file changed, 10 insertions(+)
>>>>>>
>>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot=
/dts/qcom/pmk8350.dtsi
>>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>>  			status =3D "disabled";
>>>>>>  		};
>>>>>> =20
>>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>>>> +			reg =3D <0x5e00>;
>>>>>> +			#clock-cells =3D <1>;
>>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer =
*/
>>>>>> +			clock-names =3D "xo";
>>>>>
>>>>> I think we can skip the -names here in bindings
>>>>>
>>>>>> +			qcom,num-clkdivs =3D <1>;
>>>>>
>>>>> This should be a hardware fact (# of instances of this block)
>>>>
>>>> Are you suggesting to update the bindings and driver? Both are a
>>>> requirement by bindings+driver currently.
>>>
>>> We can surely drop the -names requirement (as it doesn't impact
>>> anyone) and use index-based lookup (since there's only one input
>>> clk that's trivial)
>>>
>>> For the other property, it seems like there are no in-tree users
>>> of this anyway, so perhaps we should just add another compatible
>>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
>>=20
>> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
>> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
>> devicetree nodes for it, as it's probably just hardware copy-paste. And
>> I'm guessing they're just completely indepent clocks with no need to
>> manage two clocks from within the same driver.
>
> Indeed it seems like an exact copy
>
>> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
>> entry that defines the number of GPIOs on a given PMIC. We could have
>> the same here.
>
> I can't really decide here.. maybe it's 51/49 for separate nodes..
> unless someone else has some meaningful argument

That's for the binding folks to decide then..?

>
>> Most PMICs seem to have DIV_CLK1 only also.
>
> Yeah I was surprised to see that too

I dug around a bit more, and pm8998 has the most (where I have access),
with DIV_CLK3!

So even for those PMICs, it's just 3 nodes, so fairly limited impact.
It's not like a PMIC will suddently have 20 DIV_CLKs I imagine.

Regards
Luca

>
> Konrad


