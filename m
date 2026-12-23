Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004900;
	b=VTrAFII+WSkwW+bCDp8znmpDJAqy2ODWR0HlIYxu/mmCGH/UtiyqY90FHAuY6uLyyplg
	 jO8jgnk6UxercVKyWR7JGBcNUXRI3RNju0ISsGSu2YKEeLV0W6RyFD59UXePMHN2xQXrT
	 vOqnqLYEk+gMW3Zq7PKCaNPZh5HoG7FprQyYUDJLlfSy9DI9yh1gn510oCKPwj4qiigP1
	 aHjfAwbRQNx6+yZDQQpF6rpH6iBg0osER4gdM/mXR24nQKy0EKH2UB/F3zfL6vzsrta6I
	 WoQfIkr5ThB7sh0jJQ8foviFwo6M6TFyQuRlGOMogAEeXPt4OB9V6dnPe6LXCklPkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=udGVhr9V2Jfw6JWAWeJHbRO+ubhLIAY2rT+SEoYKvfo=;
	b=cRwNTT5DGIWIzLvdABrwLiW1idfFjewsOBAJmawdQ9F7TS8ijv1BRF6YhV0VmXVUvPT2
	 kogBQRlMWAaEL/Tmfm+IhHWTkZbNT9bhi/iX//6TBjej9AXKs1tyaSMqR2Cg3GRCx4XTj
	 T39u8IDFgJe5iGyifEudZaANj9JgcSgYwtEAI9Pi6yilhgj1c0QG8BVl2oGfaMRJhOUBN
	 Ix97BOkm9U4Cin9vCY4ega3KZu4ltj8xCSPDV0s7ftq8RnRuEQz6y5dCtUgeSHryObswa
	 NcT6GG76ZU3CJl7bkBmdGTZDkUNUC8NgPFyk+4SeXnmbHirinJqdIc/UfTJpB1zidfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jn/dDTr7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F592606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn/dDTr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E341F000D9;
	Wed, 23 Dec 2026 05:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004900;
	bh=udGVhr9V2Jfw6JWAWeJHbRO+ubhLIAY2rT+SEoYKvfo=;
	h=From:To:Cc:Subject:Date;
	b=Jn/dDTr7QHy3cQsO7mAxcsex1c2FD+16njDMycKYLsiLeql7ekiEabxgJMnfSfkC7
	 Gs7L/ulcPb49vIoEkBqXTJ4BTmEzviOWnhxczdC4j6idMc+r2cfZ7dcxoaROvSA6qa
	 Nhr9X7NKnhZDWsi+U5P7YEJATdWYt211+x6URxTi3Jse6+plERZZm/JyGOHerfAoSM
	 WxDRy7n2QivcxiGmSGkVuRNrBAtXtOd25S6lYtIrT/dgVYxfmjiuL7nsaIRDQNa0tT
	 hYOhBtJsjhsFlepf3KX5PpUWq8vHw/TRFHEx/WfUCt2u19NVV+2/nM1hLb78zibIwY
	 yugg2eET/XjYw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/3] crypto: Prioritize library modes over template instances
Date: Tue, 22 Dec 2026 21:47:08 -0800
Message-ID: <20261223054711.170101-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

This series is targeting libcrypto-fixes.

It fixes the cra_priority values of the library-based mode
implementations (e.g. "hmac-sha256-lib", "xts-aes-lib") to be higher
than template instances that use the underlying library-based algorithms
(e.g. "hmac(sha256-lib)", "xts(ecb-aes-lib)").

This ensures that if the templates get instantiated (which generally
won't happen since the direct modes mask them, but it's still possible),
the instances don't wrongly override the direct modes.

To allow fixing this more easily, patch 1 removes the unnecessary
priority boost from asynchronous hmac instances.

Eric Biggers (3):
  crypto: hmac - Stop boosting priority of ahash instances
  crypto: hmac - Prioritize HMAC library over template instances
  crypto: aes - Prioritize library modes over template instances

 crypto/aes.c    | 24 +++++++++++++++++++-----
 crypto/hmac.c   |  2 +-
 crypto/md5.c    |  3 ++-
 crypto/sha1.c   |  3 ++-
 crypto/sha256.c |  6 ++++--
 crypto/sha512.c |  6 ++++--
 6 files changed, 32 insertions(+), 12 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

