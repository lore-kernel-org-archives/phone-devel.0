Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151979;
	b=ri0hTA4MRj2AoEZgU1b74+Id/EdIWUrn8o8S1g+AK9nfhFqTS3utWRSR6AyLTs8frWTP
	 7McVk1NlCLpqMIQLKiP+PTGqs5kQ3Fp/ysdzZ4+NE4GLlW0Dp6ooNzEAhnlTMZQ3UmSx2
	 cilbMOKoB+JeVhAe2TP4JtIg/ynBvmdhME06jcTEE0WcWtoQoheVO/qwyoV79KNse1l//
	 xYiMlQe44QnGQF668V4OGSnC1cUESqH/5MO5e7PzqPqJ9Wdvn83y+39mDJTqOrkjBs0Tg
	 oOW/I3OSujBEMxkMLtWywj5kz/laMsjH/DojxfBOCIDzFFRrS7AMbmNPPDAyqeELV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151979;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FNLpFhvceocLXS6wElPe/VE1H3QI9DG2HOE0vMnMlb8=;
	b=aa1Ve7R3C0bH9bFh9LYI1WBkk7V0db/NTtgYbCvvvbrD2sOKfGuZZruTZtMdn0hgO4g9
	 8r/HKu0Outht7h8Q7Q3xM9B/8L70sQB9qzpPmIeevLnXZshU+CbaLGJmSkSt/PND+DHtr
	 aKdOJHbV1cq03J2sBnmv2sSmP++ggCWCrPKnXUIinttiRm4HfUvISk6QPiih51mm+yVSO
	 7i/s1vm9YU31gTPAwvhmLnBp+FooxNxohZo14MSoEV5bLGaigVokWzng3sWBmA3biTHeq
	 UFR0lYyHMouWvJIJMkSdP2gBt1JjJfVDziGiUXcttrVtuVEF8WQNUoaq0tmozSh4Oig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zG2rTDae;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02331606A327;
	Sun, 13 Dec 2026 08:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02331606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zG2rTDae
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797151976; x=1797411176;
	bh=FNLpFhvceocLXS6wElPe/VE1H3QI9DG2HOE0vMnMlb8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zG2rTDae6+OVZme5Zd7G0NcGjtnFv6h1XdSwVim4Y3qYyiLFYUfWeIUtr7zsZFqB3
	 MKEGWbWlYR+2S8dcuhrcRS0zZfVYnTmbOscUdrTsXGi4V13tv+2PuvZyPpcCJUL7pI
	 Ougr3WsGMV8EOhI71//RH3V60zLTxxKAG/k5Eq6r4Yzbc7gpbAXx/iab86SHAaBHsI
	 WVYRiB+upBcPlw4oqFJH2lS1tKScfYGCJi/Z5VbZCgyQferYkhIDIEqKj51Z2118IQ
	 QiQ4sLCBev07xNxp6Qub6O34ZwfqsnYj2JRJAERdg+g1R+ixpbXRhi28Lpeet76OUq
	 TkC6+aN2i8TpA==
Date: Sun, 13 Dec 2026 08:52:51 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
Message-ID: <Ik3IdzcaKnmvcVPqOVWeAOv1s43Go6ayufUgTAe8mkjv_06-OsnETQ6gOeqJ8-UzhjNIUSke1XznZnOmJ8hFNRjbgC1hW36kDEjkIWTVkjs=@protonmail.com>
In-Reply-To: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
References: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 9a92de63c0f32dd9d2927c78c2e08f6922474122
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 10:40 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) watchdog is compatible with the MT6589 one.

It's almost certainly not compatible with mt6589. Does mt6983 happen
to share exactly the same reset bits? If no, either add reset support
or at the very least make it a standalone compatible.

Best regards,
Roman
