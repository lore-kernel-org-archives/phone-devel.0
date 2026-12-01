Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140898;
	b=cZna2AUDVuoqQi0XKgfsh/QlqnmYgWNm1lEJKhzjm5Sc7JWWZXombrOkZuMFOAnBVzNZ
	 cgKw+0NSbyib3Tm+ODvnenYowo5BYNDxZTThgoGG6ULkeTyoXy1UTNow0O4jdkFupqv/I
	 JH7zzLf+2wkR11Jy8dNVVfsO1V/kMKtgHx/587tNM3tF81aKphVDZivD98NwAWW1ihBk7
	 uHx0qmb0HxFyuXel9ObA2BPjhwGMdbU5kJf6UrKtx8w9E1q2JGb8mlP3VhkkjchECRyzW
	 q4WhCHO98Di89nZOoiDLr6E0QmSVNvUlPd9D+m2Zt08fm3UicWgseMXxAvZvSUIUYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
	b=VIVH+ET44bcXM06mSkzl3AQQBnBSZXUp0B8nnLwZi0FavtRduFEs0NcteXtrki1QObfy
	 PNlxhir1ZVhMW9OYaSf/kamx60sQMhKt/s3acjUFQAgZlY5t3IFJTOAZQWWGrFbJnN1hD
	 7pS/K+4ruYukcMpt481oIxRYdNtkVqagWA6v/kxsJsNqBCrxqvGE7xsmtxu3kpg6xzwh2
	 /Y+mH5BtIrABCnj2NZWZLQuzznjhOFcd8qwCgV9b8tFBr4z5BbTYalnMbpT3fkwy8pKZK
	 td06D0K0ndz8rRK+TQrKtCvTgAxpQHsVgUrb16YDjZr9lIIxIL1k6nzmMWsMe87tIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C580606A327
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 16:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C580606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so11488181a12.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140895; x=1796745695; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=M+qfHQ5IUhTHUDE1Iiys2chP1jxkH7vkOfsK63daRCDB5gEYxB8orx+S65YsmGZXov
         KMjaRhxnnkWDInvcE/+1NKupPuM+SE09MU0D4FGkIUse8TBlo24n2wL6zJta64nmtFgL
         KP3M5UXQgLc7dT+bz3QPjaQ3ajvx6C6j9M+ogN3m8GsBA5jikGTaW1WAEyFWX4QZ9s/4
         N0HNswA7bDAg5VkTC2HthSL1CyEPbtEe21Q6CT4VtwytEzCCvMY3AD2+HPTcOH9qfn3s
         tPFSarwg56fQkCu3Ed8BBol/TfPJStyzCgk1HHNnIC8aflcvI20ctLouHLdtEbi8hViE
         IFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140895; x=1796745695;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=CTK6bSIeBbwrg2nuhAh48E/myKr8BsB/x2OobCV7kNZUUICKW2/MoCBTG7fPy4+oCi
         dkjpo/lbpYjKaACUQ+Sg3DN4chfWJ9FYKfzndTOpEvLJYgFP5JLpwxh0odfWQtE/C+Ii
         /1JRb3yLq0aeS4WC1bz2sluUWGF7NSIa1HQDt8x23JRiGzeLeLF/EjzIoP8O2YfNGhUQ
         c4Fyg5r1zHBubCcS8vhS/OXLqzIKlhdRGpfm1nZKxeFQ8yuqVhfoHNRJNz446rEQHYVL
         NoT1/x4207eNVRXEw/y1CYB0++pWPkVsZ3WnoiyPc08upG/Qih2Vacm+aCbG+q9A5zC2
         4j5w==
X-Forwarded-Encrypted: i=1; AL+hErFRi93ZjD/Lru2YJBpbLTs78dZV2Z3/asJgj3z7DGrIi3WyqDh2aLiPpAGOEIAxbsSc4pJ3DOrEPwPhPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8xfme7S0sWIPYM/Rkdb9WG4+I2KOzvfd3G+MmanLvp09/0uHu
	1LC3pdpD5vfrzf0afgAJLzIvVgRq/EF/3+yAQYz7dfk+4KUpjJBrT3a8E4PJbKHBhtxlEHvJmAd
	8blu3
X-Gm-Gg: AZFdTZdiZaUPnR9Hq8gsIoJiu+LNDJrPV72U7CrcEyt6Cy/sqeFCyjyfr5+GSHRwl20
	d39GVNv33m+PzwMDJKJw/d/FTEgLhjFhENOC0kg0OPm7Xf48VVGEnYZZHWqaXc7V8W4BLeE829Y
	Pczesa2lc0wc4SIf/gKWvcULOuw8bN9TqGfiRYVTDDLFkV9/dEgOagpZI7oiO7rAr8Z7FqdShSR
	nWKKdRrjz4r+XaN36CtP/bnrXtXf3/K+8sbMBLjBF5kXyO3TD4s3t2Qtl9RT9JZsBnc3vlGh+Fd
	zWJMtZAKfDTKosrDgDSn+0UwN50mmt6+HTvsSdp1NE+iCNESHf9FwJKjduM8M2sEyC7Cy4/6MgN
	QkIt3UV2/gBml5eba77w0fHlPPkPyLPH8shdw2l7dM9Wy8fjlby0n54ZUgJJKue2k484sZpGKMK
	YE19H6D+BXoFqW8QjCibOI5tuuXXjeThYQt5bKKBoh7PzGMlgCnFKC2Tu48tKswrYHWxqAdpq0o
	oVfaBK6Ay9N2JF44SuDWpbiSld7kqEtbr/UEePdQ+rxgrOSnZ5jmgHkh8c1kwK4A/nHtBMjirBl
	0aorx6ZGDg6EwVY6a1mLqm/4PdhWELVtoki4O+GiZTV5189yaROnmjlmaNlfmlbEj4nexaTo3h1
	WRN+LusY=
X-Received: by 2002:a05:6402:4447:b0:6b8:6f17:5a44 with SMTP id 4fb4d7f45d1cf-6ba37eadbefmr25548446a12.24.1796140895149;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:34 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/2] Fix swapped CSI*PHY & CSI*PHYTIMER clocks for
 SM8650 CAMSS
Date: Tue, 01 Dec 2026 17:01:17 +0100
Message-Id: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2pq2PERX/odhMdRBRi0lHSQaw
 r8LuHd5knPPnUAoMgmckgkijSwcugXsLgHXYncjxdeFwWpbGKuNEl8WuVYOvYhyz+AeonJCOtZ
 IWY0NLMs+UsPvrXqpfiyv+k5uWFOr0bIMIX6229Gs3v+H0SijbKp1pssUy0NxbpBj34aO9i54q
 OZ5/gI5hbB/zAAAAA==
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=882;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=SA2/goEtNIDYA0HQl9EWul/Q8KQoKvtQzsgrTI5XXdw=;
 b=ArPCfxdZlx+P33fWy9BVB+7aTOh6r8J05scg3Lqh4HDOI+OuMoxR0EFaq8x919JjUvJWLtf01
 3+UBowljOegCzy+t8quRUe5QYEjYQGJz18KuOvcowz5S4xEoSiNi+Fn
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Just a small fix in the dt-bindings example and sm8650.dtsi

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Add patch to also fix up dt-bindings example (Vladimir)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com

---
Luca Weiss (2):
      dt-bindings: media: qcom,sm8650-camss: Fix swapped clocks in example
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks

 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 arch/arm64/boot/dts/qcom/sm8650.dtsi                           | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

