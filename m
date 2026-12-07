Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667731;
	b=DBPfUXroijtgq9G3fncnQ9sA0VSvVMV48bi8/EGkJHu1ZRc+S9QkStItw4XhY2bUVvtN
	 xTJqUJ3ieukc0scXRmcXoBYJYBUvl+owNYRJrZGXORFTyxNwjUzkVZeK644zxB7VyUBGI
	 imQBw7Drhu4FbPKDlS/BYpu7arJppUC7tlWUpTpedG859mq2QcNPrIYvu+9yiwVCupYaJ
	 FYIu+7CXRyHfQEkau/XUmVle4eZO6yvua875U+SsBgK0E7ZyKzUUugcbttsGeCxgVCt3t
	 IdreYFTbrMbhbKEWV9UhwJXdX3nOkGCm0A7ghDDpeSi71+2tkn9jVCZgOXtidA0iJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667731;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e/lQHSI4jrkr4ePNbF0lR7oVjmsWAMfSvTgrXSalZMw=;
	b=3PXHctUbZQ2SNQa61iDJUdTC5nQ6j6+c/TluIaDqBWC0DFhFcQc2iMetiyuX49NQ/m6w
	 krnAsZkaIuUMJx2tkvem0PF4i/B2sZD8qnrifkqfyGDG2Ei+UhFxzbo0fMGyy+LuLU1m2
	 36dV+O8ullGG+0bHUTW0pqc6vbp8gEVqPX1UTMPzh4PcG4DZL4KNOJJ4Z6AdNPsfUmUZH
	 ZpX7nN9+BGH2w2k22otlA5kqgsloqIlw4T0HNaskLSRaTRC/O65ZzzeJjxMk30Zurxfl6
	 Bq+LIzvCUNAD9i2DZcZjtSw79cYaLYb9Ff10uAwI8vP5lHYz1OKJ7RKdAKA4sK+I66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=W0CjyXVj;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D28606A32F;
	Mon,  7 Dec 2026 18:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D28606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=W0CjyXVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796667728; x=1796926928;
	bh=e/lQHSI4jrkr4ePNbF0lR7oVjmsWAMfSvTgrXSalZMw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=W0CjyXVjdukhjFvJrsy7H/u5IwY0yFjWu96c19ef5g/0TXZGvcMSYYjlNZJq6MLPo
	 UsxKuGk1eDlzl+J4gzr32boMkPg3mqwFJ2ughYsVuzf5nETcW4LVnbPA2R+Uos9hyj
	 fLvTmul7YK1ZpPWXtYqFnIq3WSpBY1bHSMQCLFoTRRrocbbWzy4PbUls1cTusiQ4Af
	 Xa2xNlDX0w/EQVR9h/j9z8HnFdBpnRmiPFnj4ZtxVAX5ecbfz2rGTew0+zfPQDotfY
	 HFFbEjF1ZdS5VLWcf90imIkFdks0dSMHKddl9wkPl2hF87cadzFiKwD9vm19Uk0Rah
	 x/YDTzbfWsxYQ==
Date: Mon, 07 Dec 2026 18:22:05 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v2] crypto: jitter - fix permanent health failure flag using &= instead of |=
Message-ID: <20261207182130.979842-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 4a1e8df7296c630737716655b006d81be81704a8
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

jent_read_entropy() is supposed to permanently retire a jitter RNG
instance once its startup retest confirms a health-test failure
wasn't transient. The line meant to record that uses &=3D instead of
|=3D. &=3D can only clear bits already present in health_failure; it
can't set the permanent bit on its own, which is backward from what
"mark the permanent error" needs.

In the common case this line runs with only an intermittent bit set,
so the &=3D clears health_failure to 0 instead of setting the
permanent bit.

jent_health_failure() only reports a failure when fips_enabled.
There, jent_kcapi_random() panics on this same call's -3 return
before any later call could observe the incorrectly-cleared state,
so the bug has no observable effect today. It would matter again if
the panic-on-failure behavior ever changed, or if this code were
reused by a caller that doesn't panic on -3.

Fixed by using |=3D to set the permanent-failure bits instead of
clearing everything else.

Fixes: cf27d9475f37 ("crypto: jitter - use permanent health test storage")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v2:
 - Corrected the description of this bug's impact.
   jent_health_failure() only reports a failure in FIPS mode, and
   jent_kcapi_random() panics on that same -3 return before any
   later call could see the incorrectly-cleared state, so this
   doesn't let entropy generation resume from a failed source the
   way v1 said. (Sashiko's automated review.)

Verified with a standalone check mirroring the exact bit values
(JENT_RCT_FAILURE =3D 1, JENT_RCT_FAILURE_PERMANENT =3D 1 << 16, etc.):
the unpatched line reduces health_failure to 0 starting from an
intermittent failure; the patched line correctly preserves and sets
the permanent bits.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/jitterentropy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/jitterentropy.c b/crypto/jitterentropy.c
index b024bff7024a..3f2fe61c25f4 100644
--- a/crypto/jitterentropy.c
+++ b/crypto/jitterentropy.c
@@ -628,7 +628,7 @@ int jent_read_entropy(struct rand_data *ec, unsigned ch=
ar *data,
 =09=09=09 */
 =09=09=09if (jent_entropy_init(0, 0, NULL, ec)) {
 =09=09=09=09/* Mark the permanent error */
-=09=09=09=09ec->health_failure &=3D
+=09=09=09=09ec->health_failure |=3D
 =09=09=09=09=09JENT_RCT_FAILURE_PERMANENT |
 =09=09=09=09=09JENT_APT_FAILURE_PERMANENT;
 =09=09=09=09return -3;
--=20
2.51.2

