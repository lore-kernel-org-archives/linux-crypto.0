Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004370;
	b=F8LK6Y0idBIifnMUPZcJnUPgO6JXqTvO7PU+q0yqFTjZ87t+ShyKXH7IWigAnXe/1F6f
	 sVc7AT1O7APAW4Rdnn7ND9DdrlZfZOpyw700UCdTQQnLdcCCn5I0LVyLR6E6VC4yevE7V
	 6eSv7z+OK9lnz54s6MxDlJBlvd34JdAesZz+2dHHnGC9+h8vEArG4CKNJoW7YwXGH1lon
	 IoFfK6qFVKdmuKMx17KktU2PTPpQBMXpNB21LSB6sL5WXlcjLo75TFQSlJwcBD3zPAdw4
	 4gM8pPGHh2SmK0YlZAschwqpIYwqr8xWwSSxVCKWoiFfvZH9IKjDRPV/O3QFVyO9FQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004370;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=If45xZ1mmNfgVHW6XdzdNx1QQrTSiam4R9lZlccAcxQ=;
	b=z73inF3TwI+lPV5ooo2s1TabtUyso8GqtnpJs2s5Gjuqylbmg5dKThII895K0swmLCi2
	 AZjwWQphFJH5TWUFPkXI0EjqvY5GJtCKNnQ8GeW8CfYOiSMBOteIRD+GfMTVEIltmiDt+
	 2lSQL9gjWclnaFBotaXzPD+o3UX7lRTFfzSM1n9WOr9s92CT6kiaSMVeH3rZEhoXg5zXz
	 2jS17f53wEdk+x69vqdew6kpBWBH1dYGrTfubVnewwNtdlxdbaabYnV8WTnKZYDR1fDBa
	 ZYRpgliBZST0cJrLiG+gF0K2ntnusmubVlRx8HytxMAFkCi3GJUfCbgW2QnYrAbUoww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k1c9Q030;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B096606A31C;
	Mon, 30 Nov 2026 02:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B096606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k1c9Q030
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D240844BB3;
	Mon, 30 Nov 2026 13:06:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004361;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=If45xZ1mmNfgVHW6XdzdNx1QQrTSiam4R9lZlccAcxQ=;
	b=k1c9Q030ve5cypiVwmwtpgaU89/q9c5xkusawcHZfd1o5msXPv9WZ38pr879F3bHV5ljF9
	76zOo8h6GCNzKetZxU1Ls9sbi0VBSjk8PAk8q9o5z5hq7Sg7qcgFrDsAogfRvqG69t6+1j
	Nuu4EoLDoQZexnrpH0nPS1YyAURWV2sn4CgBnt67A3qcPU1mjZMnKAMTD1unYe4fFop4j2
	wAP7UwkVlZZas9c1hhopYju4GTSCuHKkqp30uqjUCz09i7z2eY+XoWvLOHCrDClxEYkdqv
	AhR5vbkGdwcOJ+XvmNuGjwN5+kS/On2RtoglVGZw5npmAnkf0yPsSt0WWcFqsQ==
X-GPT-Reason: legitimate_personal_communication. The email is
	a technical follow-up regarding a Linux kernel patch, which aligns
	perfectly with the sender's identity (alastair@d-silva.org) and
	the personal mailbox (alastair@d-silva.org). The content refers
	to a specific technical change (arm64: dts: allwinner) and provides
	a valid link to lore.kernel.org, which is the standard repository
	for kernel mailing lists. There are no signs of marketing, phishing,
	or urgency, and the interaction is consistent with developer workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable Crypto Engine
Date: Mon, 30 Nov 2026 13:06:01 +1100
Message-ID: <20261130020601.3588372-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-6-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org> <20261130020253.3574516-6-alastair@d-silva.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please disregard this stale duplicate 4/4 patch.

The intended 4/4 patch for v2 is:
  [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards
  https://lore.kernel.org/r/20261130020253.3574516-5-alastair@d-silva.org
