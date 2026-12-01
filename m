Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139821;
	b=uKSQDxraR1uVQQGMYKBrZ2JX70z/pNciSHe8ic3rf669rkBuzhwgyMDVfGe4IJGXJ1z+
	 a2W/zP8POduIAZEm1UFb+tPFl8KmCZxcauCkXj6EBzmvIRQuSerIaCYTFT5xaqiXnERhF
	 jjBmOSM1YDwzt4aw/dmWqF3Tq8Buq9VW9PUec2Ar60fWQlCbExFRVsT14s3jUH4RuRV0b
	 d2FAk+WrMALkeu8lrEN2wpQn+LvC27/qz64MQ8kwwHzic/TaCupdlnN3+CmAE6XYzS6DB
	 bEWHvfeA1u6Pe2dDRZgCHZxK8IOz8WleuHx4zuv319Kgp173pg9FRzgr224I/gzmwvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
	b=pEaSzCpkHcO2xr8WjATq1TygaqkTyHaeN4HasMVxDrf5JLGE5S8Tg5aZ/jqZW0P5qXZt
	 d6v+8AwWXxf7KSeoY+oNtjmCyHVHhPPL7li6arzhhMhKCzf7lTcJ3sjEBbX9gBXyJaFwM
	 mz35ZkLUkndY+KBfBqCJMtH5+KwpAjDhgkzf7AW16TXp0+hf+4uu4qlEFhs+4o/SZ8EbO
	 Jdo08y3I5uFS2UabpZcmrP4ifyUIjNY4PP2Ho04WMyHQaN/gsiKxp7radYI/Q9+Oz9z5Y
	 7HTnpq9uhV4ImrxUUOKXcuY2ADMXRc1b/U+Bw6UXpUf129bTncn583leYFXbJ6QGRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AAB606A32A
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 15:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AAB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so8375150a12.0
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 07:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796139814; x=1796744614; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=0dkcy8EEM2U6jvhR282b61oLghO0DQEE9xFf0ADMvuU1D+Jh8F5aGmlNWD/xy4cgw5
         39XCy3FDBSZmUqLPObqg/aNUww5EB/8dYrGVUuMZDOYzyAy1HUbjb98m0h95bF3dzn4L
         ZH6UB/bfQPsjD7wuGE/9fkqkkEWmBxe0bR6jbpHX7UREul7h//s0i1kKzecYZAi9P32U
         dgwVMOwuFGF2Pb3zqxw0Bh/CLyMKQ2ASr1a4rmvssSagmstEifI4fIO6Qrfye9396CHf
         J7G2bNoLGTnQTVEAXtUsMR09jXu4U7lytkaAt2XbTS7KRLO92bw9MrkwduUYu05t/y4X
         VebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139814; x=1796744614;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=sB5S11inXZ7I9UbekI3yqhVI9xaz2yUOLurAM+rEpIGuUknKTppeJu9370wrEsoOvK
         bULfRCOW+bbEZgvZp82Ywr8V4YipWY7zJpiUbgJlWjBaxxmtH/nDwqH8bvUJKyMvFe3e
         EU7TOapoldQYyw90UuW0w+mxwv5rEypU9JDDxTZnMv/DXJvFQ783KqYFTv9fizFyg9f7
         fdzl74EsiSulRnnwiBevtFVdm2Tf2j63xkQmHP250DdJvU/jrOMoi+2Ykoh6lL4r3kfQ
         9KR1AKb57R8Moc2fAOmTTCBgGCBrAKBsDuAxxrCZJOsl34lE1y6w2Qs73rZKJOHf4Ass
         F9SA==
X-Forwarded-Encrypted: i=1; AL+hErHRFJP7lDigULz4oyxJ/KBwoGS5WAvllg1wb0cNcU6juRmQSbtNcjuFk6flv9pc78xDmGhzS3hkSb2Xnw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/AfsHJLavFehLDo9nJRO/a6lulSp5P/EwgcllJvpVdLZvRD+Sw
	Javz/O1QhyZI0CUqRSjmKJ387pj3HmEjM7gVFt5jveUwIF4ABESgIeyjODi1Zb2lCis=
X-Gm-Gg: AZFdTZdDGrsLAwISwdLNMwtZsorh4VARosgTeeZyzTRHhgVk2YZj54/d0knElEbzrBK
	izYULyNSnD4a2G2xRTm2zXX9syOyUQ3/0k8QVa2Uw0PO0AuFruoVjJQ0AA11NDEpkfFVqQhJHfs
	tY0qiinC6r6cOExRDuTy6XGjYdGat8LV1yUGFNG9xgiBFzrOBvEa02vEFPh/j+OXuSntYRwGB1+
	f47OcWd4ed0b1HFWN7RZ9L1lYqzUJmMM8XHR/ireToA1vCY7Onl/aqqE29xOxDpUo/vO5rVVr1F
	0ghcqXeAMwoKKfbMEyEmHyz5L2tYgBbcTw0fnix3RnzOq2TTJDyJB1/Z85v199gF4LuoxJ7BoKe
	ww2G+y+dJH78vGEu/a4+FZbUYE2imkr7yqliriiNlaMReMyEqBGZBO8CgKqJ47X2R/29SzBnFpj
	OAuiXEedWG/sJn95Uz8iDCjzx7TzakJJ8E7VHfFGQAJ+CEm1U1CG5gr0PrkWcdwPTPAqV3vGDVx
	h2cqw/A0m90d3IzjhEFx4rsVySWPg3BsaK5I7EsLU23TLgGDPDq7hpG/QJKM7YYj27U9lhGFagm
	CPEwBHJXBf9jHKrMeEn8td++zJUzxdkeEYYSKmKX0Xfezy+NmTSTY8uhBejFbGsKQUwTyjpt1A=
	=
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr29249632a12.42.1796139814218;
        Tue, 01 Dec 2026 07:43:34 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb11ff543fsm8174694a12.2.2026.12.01.07.43.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:43:33 -0800 (PST)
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
Date: Tue, 01 Dec 2026 16:43:33 +0100
Message-Id: <DN9IFB18B5ST.PTF44W4P0SNA@fairphone.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>, "Lukasz Luba"
 <lukasz.luba@arm.com>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Laxman Dewangan" <ldewangan@nvidia.com>,
 "Bjorn Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Hans de Goede" <hansg@kernel.org>, "Jens Reidel"
 <adrian@mainlining.org>, "Casey Connolly" <casey.connolly@linaro.org>, "Val
 Packett" <val@packett.cool>, "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 2/5] dt-bindings: thermal: generic-adc: Document
 #io-channel-cells
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>, "Rob Herring" <robh@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-2-14d5d309ebfa@fairphone.com>
 <20261118164229.GA2892053-robh@kernel.org>
 <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>
In-Reply-To: <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>

Hi Rob,

On Thu Nov 19, 2026 at 10:13 AM CET, Luca Weiss wrote:
> On Wed Nov 18, 2026 at 5:42 PM CET, Rob Herring wrote:
>> On Tue, Nov 17, 2026 at 09:23:12AM +0100, Luca Weiss wrote:
>>> Document the property to allow using this sensor with io-channels.
>>>=20
>>> This means that the output of generic-adc-thermal can be used as an
>>> input into a different node.
>>>=20
>>> As a specific example, generic-adc-thermal takes in an ADC io-channel i=
n
>>> Volt, outputs temperature in degC, which can then be consumed by a fuel
>>> gauge driver to provide the battery temperature readings to user space.
>>
>> But this is already a thermal-sensor provider, why wouldn't the fuel=20
>> gauge use that provider?=20
>
> thermal-sensors =3D <&my_generic_adc_thermal>; could work, yes, but IIO i=
s
> way more flexible and can support the required use case very well.
>
> From what I can see no device binding (or Linux) uses thermal-sensors
> apart from thermal zones, so actually doing this for another device
> feels like re-inventing the wheel when IIO already exists.
>
> Please also see the cover letter from the RFC[0] under "1. Do not
> implement IIO device in generic-adc-thermal"
>
> [0] https://lore.kernel.org/linux-arm-msm/20251010-bat-temp-adc-v1-0-d51e=
c895dac6@fairphone.com/


Do you have any more feedback for this?

Regards
Luca
