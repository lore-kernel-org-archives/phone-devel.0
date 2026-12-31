Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703963;
	b=38//AentwugtjHzSqWSfrwBFoRRco1Kx+xgN144abgP2X2HDh/ZyXwnwh8FNmzJsvSPl
	 9vwlsGeLOdIEcWCI4AU8neXlNV2YxmmlZSxQ6tZIl0RdbO57txnKbayWqylmSofPjEnm3
	 7Xx5WcWtOBfZx4+h2licET/hCnvQ2hSrPIzhOhktdCgzaI6knHPmehvP2rII6DSAbapdG
	 xZn8POBTJPM+2nrc9MMljDWeCcht2yrpIgq4TupLY5Dl3CVzKppvXaKCT/Gi/zQLsBhR+
	 5mUwfP42CyOXvDIZY1rwoBQNJeA+zAuwi9B+IwnA2TRvNMyNQZIOvRecFI/UJ7ayk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HAFoselcN/7BLvEyf0LaVna4tWHMNzpIBRr5rI2k14g=;
	b=cA5WiSC8DBTthca9G8i5VgI6lIUdhE+tveCgXlAM2T3ucbenM6SPZiNHzw0lab/gIgFG
	 h8Ve5iUpjmsx8PWhkPlsbUA88cm1ytZRCR+ecRQGaQ6GwwpWfZzFOawHWfUtKz5phzE86
	 eA82cMdz+xH/pb/c3AZq8W8zZcIMHLT3fbKaakQAKviqur+iZbvelmcoWn8dgSXtXbaL9
	 opbLiOQ+Y9R2Dh2GqsBFa0SaevK+q2SlE/I4TYYtg1CCB9TPGJ1i41MqmT267gLMGOPj+
	 RakAkTq+D9dQrV9j34tnIdzrtCZKWTUcqULcwFNlkYD+f75RQ9R4haprtVpla5f2PQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2FeJsYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4A8606A31F;
	Thu, 31 Dec 2026 07:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2FeJsYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB911F000DA;
	Thu, 31 Dec 2026 07:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703962;
	bh=HAFoselcN/7BLvEyf0LaVna4tWHMNzpIBRr5rI2k14g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n2FeJsYkKst5FiLRoo1itaQGTn97MpBiyl0y1leGvJs9IDOgBd4AT1v2xYCPdqLH/
	 RhYrfExkiAm3H7cv17pgpXR0wv/j0Fxi/UK5/kcCcmbk8/zTw94BUZkkD9PR2+ycHv
	 EFmjuC3MgrfkNrBdYEjOeVVhGhzMohw1QQxLSTixHcOUqktSk7Rep/poLYEBEkIlrm
	 5OtewG788cr+TGHZ3Lto4N3ESJ1CdRVNq9pVQdR/mQChZhF0yluWRr6f49BUuyIfm/
	 kD0ok/6wIzVdXTyYmg+IQ9hXlgkYudhER8+I0bIqXk3bCGmy55spepWCpn//YgimUH
	 CfFgx2kBHMNtQ==
Date: Thu, 31 Dec 2026 08:59:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mathesh Velayudan <123v.mathesh@gmail.com>
Cc: mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	dan.scally@ideasonboard.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	git@apitzsch.eu, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Message-ID: <20261231-cunning-degu-of-acumen-ae1caa@quoll>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
 <20261230141404.155589-3-123v.mathesh@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261230141404.155589-3-123v.mathesh@gmail.com>

On Wed, Dec 30, 2026 at 07:44:00PM +0530, Mathesh Velayudan wrote:
>    reg:
>      maxItems: 1
> @@ -72,7 +75,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: dongwoon,dw9800k

You added this line in previous patch, so this should be enum with one
entry already.

Best regards,
Krzysztof

