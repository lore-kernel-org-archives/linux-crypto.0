Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672323;
	b=27CPtj9QrjKfvHnei8jR0uTQ2qAImorjS6Bd+PRK+KankYgvgDCmh+PpAaDQwHplYSNr
	 czAV2iATj6SrFbgiieARW/NF/QYEJR7a8isuBjfnFzOH9XKXpjIQyrADGAsvP/6k2XXkM
	 NoMVDd8rjFO71ZddUf0AVk5LB3B98iIJ/av6riMlynAAWbCaO3f7ebp6jILBnn+midhNK
	 hpio0CeKNXtddv+PwNvDw9/af1HU03FoHSKEcN75pAhdMCxLevsJfFf+MEygc8XafEW4N
	 qYzxxR+ru01G2/5xySsZKcXANKRBVByKSGh3lA75vGuacnUFoYTp5zjqxLSatgVHsBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672323;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UxNDAesM5txinpYCSKbJdPZpg2mSuPKRnsfx02su5PI=;
	b=IV1+rToe+mBEU7Tn0+5GKoNV6scH2w3N3keO+qm+QW7SS9ua3D92ukgYP2+zvsXTF9Wf
	 xUqqaK64KpC5foxA49aaljxuzglgtILeQlaD7BkDWo2OEDSpQHb91mPhtljTb0xA5aQoT
	 MMWG+Qdx/r7rbznskV76xdokUBWw1dK7dRNGuA+TkNbkzh79lTtYscbi/YEyBy8QoxdgC
	 fjv7ffLz5GSIFOTKWXRhuBfgZrAKaa/moPf2PUENure8Et48hYcKIuHpA7eFuT1idfeQK
	 8q8Xqb8NJu0hfsEty1VxRGNlN0s4uy4TyGTDcgVVcSm6vfOnzkH7JIt6t/KJSDVnm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dvJ11ety;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751E2606A31D;
	Mon,  7 Dec 2026 19:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dvJ11ety
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796672319; x=1796931519;
	bh=UxNDAesM5txinpYCSKbJdPZpg2mSuPKRnsfx02su5PI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dvJ11etymSBTW69UcvvqO6vEpyxjL/AqBJyU4SrFcC0xdjNIZZftcvztjtGNLpni9
	 ZxoOq9OdgPLKwoZbWQrxhG4bpadh4RCU1X/GyAmaOPSrDMLjSkQApx8Sg5JS6AAL1R
	 m1JkjwytTkm10mVV63PmxMrYaUOCPmyHeXXzsjsr9oP7TUuP3TdkzcUsdtxjtjpnNf
	 1k0Locr6C26+2vqpz1PyM2DuWS9PoKq4YNVUj/TVavztxUGjUVc0hjdu2BNp+6ukEo
	 iRDvSuz+XFiUlgNr3z6w3mWPGoLTP1ajoL5g+EsqMHKHdavFWgur+kSOeTehqbsdLQ
	 dm8MZbqbhTZfA==
Date: Mon, 07 Dec 2026 19:38:32 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v4] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207193820.990842-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 495cada9c767f0bdf225ff94dcd4de0a10bf5871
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

drbg_seed() fills the first entropylen bytes of entropy_buf from
get_random_bytes(), then asks the jitter RNG for another entropylen
bytes right after them. When that second read fails and drbg_seed()
tolerates the failure instead of bailing out, crypto_rng_get_bytes()
hasn't written anything into that second region, since
jent_read_entropy() returns early on a health-test failure before
copying any bytes. The code still fed the full, doubled range into
drbg_hmac_update(), mixing in whatever was previously on the stack.

get_random_bytes() already fills the first entropylen bytes
unconditionally and meets the seeding requirement on its own, so
this doesn't appear to weaken the DRBG output. It's still reading
uninitialized stack memory as entropy.

Fixed by only doubling entropylen when the jitter RNG read actually
succeeded, and logging the single-length reseed on the
tolerated-failure path instead of staying silent.

Fixes: 97f2650e504033376e8813691cb6eccf73151676 ("crypto: drbg - always see=
ded with SP800-90B compliant noise source")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v4:
 - Fixed the drbg_seed() description. (Sashiko's automated review.)

v3:
 - Corrected the description of when the tolerated path is reachable.
   jent_health_failure() only reports a failure in FIPS mode, so this
   is FIPS mode plus a transient -EAGAIN during a reseed, not
   non-FIPS mode as v2 said. Also dropped the claim that
   8f7977284331 widened this to non-FIPS failures, since there's
   none to widen to. (Sashiko's automated review, and confirmed while
   auditing jitterentropy.c further.)

v2:
 - Corrected the Fixes tag: 97f2650e5040 is what removed the original
   unconditional bailout and made the fall-through possible;
   8f7977284331 only widened which failures take it.
 - Added a pr_devel() log on the tolerated-failure path instead of
   leaving it silent.
(Both found by Sashiko's automated review.)

Verified with a standalone reproducer of drbg_seed()'s actual branch
structure under Clang MemorySanitizer: the tolerated-failure case
reports a use-of-uninitialized-value in the unpatched version and
completes cleanly in the patched one. The bail-out case correctly
avoids touching the buffer in both versions.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/drbg.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/crypto/drbg.c b/crypto/drbg.c
index d66c7211d6bb..959e87d605f0 100644
--- a/crypto/drbg.c
+++ b/crypto/drbg.c
@@ -296,9 +296,14 @@ static int drbg_seed(struct drbg_state *drbg, const u8=
 *pers, size_t pers_len,
 =09=09=09=09=09goto out;
 =09=09=09}
=20
-=09=09=09entropylen *=3D 2;
-=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
-=09=09=09=09 entropylen);
+=09=09=09if (!ret) {
+=09=09=09=09entropylen *=3D 2;
+=09=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
+=09=09=09=09=09 entropylen);
+=09=09=09} else {
+=09=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy, jitter =
RNG unavailable\n",
+=09=09=09=09=09 entropylen);
+=09=09=09}
 =09=09}
 =09}
=20
--=20
2.51.2

