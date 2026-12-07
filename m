Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616939;
	b=3KPr/XbOJnodRHvGYEnfnmJpBWm19g6HmaISZgV2eGnnmMBrUZLJMQIU05DDXKeY8fSs
	 s3CMRJyeQbDScRoRlshanIVBGHTGkM1rwC69pyg3BY7VTjMttWBGaNqy1o6wmabL8dD7F
	 0Fn7w8SCZWvOJujXRfcp5/afDaxhfJl+JuZ2EDP2/fk3jmvS+/Dr5n1dgZiwq8AcoWoYG
	 E4cRwO4HDJu8dWraQy7S2JTztk0mFoB7+qu8hWqoqbmuL+3ghXdTrQvfwN7ApAdE5B+bb
	 x4STonWTjE7Rfhb2FXVBfXe3FBgBPKt7AT8njHN/evOTWdwXHJS4l+mxrBQ52krSUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZNYtCLrXKC8vbOAMtBT/Wj0WiN7JMIh1XXG4z1TyvCc=;
	b=EzTzOm2UiWKhDucm0vU65IpmlIsUpEnZuZ7Lg8uWNAcQ0w8Hgi9Vv+a8MO/trEliaWLl
	 0B47bl9sQjMt4hqRHPSxF00R8LVScXWfX0PUzMTp4DVD5B0qNmnNA1GMC6jltEU/97gxI
	 ICqpje5v7gg5JFNQm0pg3Mhdu/HCe1cRQYZoJ1l9EEqZtfaE3hxtjyFLaT+3H+FrL//6U
	 94x8aO9b1697LmXsMqiJ6GEL+VhweId5LXeEzu5mTGGpkaML63HSaOiqAGtYJixas6xIM
	 isYI1jMNFmAoNSCqqwLd7Z79PhbIJ3hLQlJqWXK/764VQ9qV+1TOZ68iM29p/vy2T0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZVVoyWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5DC606A326;
	Mon,  7 Dec 2026 04:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZVVoyWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A882E1F00A07;
	Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616939;
	bh=ZNYtCLrXKC8vbOAMtBT/Wj0WiN7JMIh1XXG4z1TyvCc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DZVVoyWoIdaI1pNVGBUIUplh4ovb8VSUhF/IWo28wr3QY8YYB0Kx/AKone2swf3En
	 iqiTTb+7Kfmur864h+ZY0PYH3HxarfUzNeMLIwptw4NC/b76qshsQed8X5KEZaHt4o
	 swhbAT7/9wqPsO2Bbw5CIFBmZJ+7CFC3rbA8wVDq/DhS0NBoKJxQwyE1uulYJJ6jjz
	 WHc/ULO2NlKUdv650q1fSWXFYkEaC3TIS5M1kau/C5dzdZLnfCOrmoawxyKftGHYVd
	 IGM6kigfoUw6lgH+P0lgWnmrxNVTYYOWuWC/CkPRqMhw3PR+x2tyU7YfuWx/cpG6Qh
	 BICYd1evV721Q==
Date: Mon, 7 Dec 2026 05:15:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adil =?utf-8?Q?H=C3=BCsrev?= Tepe <tadilhusrev@gmail.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Michael McAllister <me@michaelmcallister.org>, 
	phone-devel@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
Message-ID: <20261207-purring-inscrutable-guillemot-ffdcfa@quoll>
References: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
 <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>

On Sat, Dec 05, 2026 at 06:20:43AM +0300, Adil H=C3=BCsrev Tepe wrote:
> The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
> made by CSOT that is built around the Novatek NT36525. It is a single
> link panel with the same three supplies as the NT36672A panel described
> here, so add it to this binding. Its reset line is active low.
>=20
> The panel has no OF graph connection: it is only a child node of the DSI
> host, whose binding does not require an output port. So "port" is not
> required for this panel. The requirement is kept for the existing
> NT36672A panel so that its schema does not change.
>=20
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
> Changes in v5:
> - drop the new file novatek,nt36525.yaml and add the panel to

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

