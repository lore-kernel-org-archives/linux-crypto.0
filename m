Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328729;
	b=ZB7dEzzGaNDdasLTczHPEX2lEBFj29TNsNgA2bm/97CZ0E4SYb67a93jkPDH6Rl9g+Ym
	 oHSUnXEPXWl2Ta04GKQ5/k6cIhYtCkaB+q2IYs5gz/RXiBWHf4iCCcMGR3rp7ZeWTqKt+
	 bkXLDfYKOT7pJP61JiI6a49rqlkLQPCUZ1Of8S9tteakyh2kbwZFXPDsLNhL0p+4gsnVY
	 2gdVh1d5v6QFmaSbLRANZG1ab37Uszy+hWHAHVouBijFQiWs+Q2kkrV24uiLkLsdHsc/2
	 /+p2p/JK9EIev480jU4Kl4sCr7X880K1kA3s3rhZhZddg/d13V+HoSJeGoudOmXzAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqFRPLuln0F7yrnkIIDfC58QW5Y6uZte61vpd4tnv9A=;
	b=hw6CqdWNuMeasqRc7rO/xxl/IjB1WWZnkYqpWzGVD2eAHvpqPk0SBbmw0FkZ/5/yd+rS
	 z0ydR8nlB0muGsfEloEKfGkkA8eh51VeD5aFl9r286ubzH9LPDombdi9i4w/xbYRWqSxz
	 RN2b/Ca/hQ8NlCFChPvyAWFWgnpJQpljxk+9XO9RtyDPVBgwmEbO+7Hrc792O4nqnS5HN
	 bZBrpXc4nP3CQZx+gHOgm4/8tWnRqMdqswMdZ0yTUCQyUUKU4QBNDLbnWybyf6JDXQJE7
	 WUbOXlx06JUXNgVODwzopC2ynxjgw3nLjGUvTWqlo3gmIFTCQqnzARKHiYA8JrPF0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRUWP5+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E9A606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 20:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRUWP5+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE5E1F000CE;
	Thu,  3 Dec 2026 20:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328728;
	bh=yqFRPLuln0F7yrnkIIDfC58QW5Y6uZte61vpd4tnv9A=;
	h=From:To:Cc:Subject:Date;
	b=kRUWP5+NZNjMjzTW/rKLL8MXIG96sMyEogcrHoI0GtkSnReQSYqIGlPjvB4ttjpoW
	 VGU2XqTn4IOWn9I0ZmLT7FOwBPZFR9RQk+Ezmb9KXQAK9e0TemBucJcUDu1VxYSB7I
	 3mYLo3sO3OHKwDcfbpm8PChTx+xvePj4k38h/fLnUmaAG74SoTefAqlubT0P13/kr0
	 e5EAJim3Vj44uH6U4C7xOuL0MroIIfGg/vpiqtYdgJgtbVQp/9Ea9+bvXFZUTI0+/t
	 vHuWN7WU0IxWbI5KiX1fGh1eMFrBDDVLd8SIaixXfr0n6fhyacgSmwZ1hyCvTIZ4Lh
	 68w4cdH8+i7lw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/2] lib/crypto: gf128mul: Remove 64 KiB table support
Date: Thu,  3 Dec 2026 12:11:50 -0800
Message-ID: <20261203201152.76224-1-ebiggers@kernel.org>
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

This series is targeting libcrypto-next.

This series removes the support for massive 64 KiB multiplication tables
from the gf128mul module.  To do so, it updates lrw.c to use a more
lightweight (and faster in practice) field multiplication method.

Eric Biggers (2):
  crypto: lrw - Implement field multiplication without gf128mul_64k
  lib/crypto: gf128mul: Remove unused 64k bbe table functions

 crypto/Kconfig            |  1 -
 crypto/lrw.c              | 90 +++++++++++++++++++--------------------
 include/crypto/gf128mul.h | 17 --------
 lib/crypto/gf128mul.c     | 90 ---------------------------------------
 4 files changed, 44 insertions(+), 154 deletions(-)


base-commit: 7845a3cc6e006f849ff882737afbd46584168eac
-- 
2.56.1

