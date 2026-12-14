Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255003;
	b=qJwYHDgIMWNwyTvvTVv23z/QZThEGFZ5qfD+jgL90tDG/mhegPXRPoElpYS0qmLCTr9f
	 JK6HXuoyOngJawUsts/+a30Sd50cbKHCtskxl/iSD4d0wgl73ulaBm+ZrG0ZCWILT7gNn
	 cgq+B22DrpwwxvbHhsGQi7V7cGm26KRGfVqBroJd9wJSmhX63M5jDFC5QSiIHdRoMogbD
	 erFVGCcEOuL/FE8bcoqinx4gM8+5+JpxJSO0I+j6mP/XC+2/oucLLcJ8bJiUA/cSdVacB
	 7aXbkhoRPZmHqyDktN1tWp5WqyFnr2mgd21MQxFj1wt9nAYlFMLKa9y2ERilABH1BrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F+DmKoeoR99c6U1CLPMTgzje+3KhNh35XNSF+AJmyHk=;
	b=5EVJB2Wab/yFWCP4pT/rFehINYXkgp44t62gjbdM8t63SzrH07AOOGwyVZ+gPCNpBGHH
	 LiGn9/XHgJXxex/y0JHmU0g82HCOi8C17CSf9qtlatc1v9/QksX9niREu0zvXPiZnAGdt
	 9mdO+b+f/AuHYZzIDyXtXzJZi/gcTClI2ltt1O0Mnk6loFYRy/nGbBAcGoWL4mUMq2nzY
	 NcpAABtSB0bcRkubN5//kSKnPoDwbHrSoYpWFK+uKivacpGpX5U7vY7fmqF8dNAvNZJG1
	 Mj0NjPP6d+chFkV3dVhD1nbMSU4bhEYPxEaDbGNWCBkuCjkPKMgqryrAbar6xCP7uBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAaYROSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D20606A32E;
	Mon, 14 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAaYROSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D275B1F01564;
	Mon, 14 Dec 2026 13:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255003;
	bh=F+DmKoeoR99c6U1CLPMTgzje+3KhNh35XNSF+AJmyHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HAaYROSWgp23SmDS2GNqRL8Yd0dNJkn4hd4VxuFkMKbaCM7TI57FuKWGTX2rZuNTY
	 3RFIqsbwCEKQ7yaYbKGVTWoVZsjEXn4qHXrNRhPfHykaird65qW3xlhbgsqR3yDjX0
	 Gcyqqg0znk/uXvjp4BMAnRK0qEWPjWpin1vKS10vlFHwAV8IkreV8Sj9O1jp9bBrJW
	 vyqHDCYYsb91J6IGaDnbGL04vbBy9wywPJVGfA8ecEY0IRjT1iv/ovBf9FcKbBcwKj
	 ToZZOofM0Y1IWm14UL/BIBOupb1if7XSrw+kd+XdF3l23/YxgeJidb5gCSeIoWSyyB
	 zsKO+GOYz4pWg==
From: Imre Kaloz <kaloz@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH 3/4] lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
Date: Mon, 14 Dec 2026 14:29:51 +0100
Message-ID: <20261214132952.11288-4-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>
References: <20261214132952.11288-1-kaloz@kernel.org>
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

COP2 takes the SHA-512 message as big-endian 64-bit words, but the
message words are passed in native byte order. Convert them, as the
SHA-1 and SHA-256 block macros already do.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/octeon/crypto.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/include/asm/octeon/crypto.h b/arch/mips/include/asm/octeon/crypto.h
index 8015a79dbccf..8c9f61b0300d 100644
--- a/arch/mips/include/asm/octeon/crypto.h
+++ b/arch/mips/include/asm/octeon/crypto.h
@@ -144,7 +144,7 @@ do {							\
 	__asm__ __volatile__ (				\
 	"dmtc2 %[rt],0x0240+" STR(index)		\
 	:						\
-	: [rt] "d" (value));				\
+	: [rt] "d" (cpu_to_be64(value)));		\
 } while (0)
 
 /*
@@ -155,7 +155,7 @@ do {							\
 	__asm__ __volatile__ (				\
 	"dmtc2 %[rt],0x424f"				\
 	:						\
-	: [rt] "d" (value));				\
+	: [rt] "d" (cpu_to_be64(value)));		\
 } while (0)
 
 #endif /* __LINUX_OCTEON_CRYPTO_H */
-- 
2.47.3

