Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651037;
	b=iJOd9IAGBaNSUaBwktAZgEmvnZmwXDXGHNJCMK3RmnIrdbLAhkzArO9+JqWX+Yo4kXaf
	 vNB0ND9qG/cJMWqxkEExO+Z0Esi4gK29Uz75XUCaysy+auiewlO3K/1TtgzG0dJUHRILM
	 fhz17d++9ES+mRDxIKQMOcZpdplPW2Rw97t7FFeqMjMHGYdQVTojnPfF9TYXkIZ+oygFn
	 kO8XFVHCsRdJGPzWLIN56Qbt+/0Hibrsx2xwVLeKgVsGenwZIGxO15F3F8bhBPFjJ8ERm
	 xOnJpxq/GzatCbaTDUsmm9VI0XrMznKATJ84PXD1ek7J9FBSpNJoPIn6JwR84a7FGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651037;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i8i4SWzjax+j8G5LPEZuAI0HBF+ShywGNef+ZLCzBAg=;
	b=WV2fSKmNCwW+HbYZqFsBuIeExx+4AyJ5pQCecApdjR4m7sYCJ3aS3aGkVV23NMSNoN2R
	 3WB8q8umsymmsWKpl0Dij/HDiErxNIAbpE6Y7tiE5nmAoutXpqCi23WwmnnyAu+y3pUH0
	 IurUsspEKhjr54VrewIL55T3q/JyM3xCCcVoiRb7dn3zi5sH/QKhNxws18pwOkdXpp0uy
	 s9h4V7J8tvHC7lv7LHSfWr5p8q8cUUry/AMosC0ql1m77rMhnTqVwP9rDIhF2rB7F5N3q
	 yICcTAa+ovbPb4eS415GPRZKq8lkQOw2UG/m4Nj8A6xtgdIq65lXD6ffT37rb+Pu+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RJUkVNpu;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E523C606A326
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 13:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E523C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RJUkVNpu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796651033; x=1796910233;
	bh=i8i4SWzjax+j8G5LPEZuAI0HBF+ShywGNef+ZLCzBAg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RJUkVNpuqNKgQC1yQyooBfLIb1L4Be6zKnLLxdfsjmH9CC/rTy2OQBDxxUa5dfKZX
	 TdUzD03IsJR7oHU2t4Xte4eOih+d73ngpYoy0E9iPf6DvWS/UvkpX6gLT1ILEFbYMc
	 KewQZzi1FZ1RWWGJY8Vzd/FJyhaGsw+w1hYQDLVOMPXmGRTmpa1ZvdnZHATj8lM/PF
	 PlXVvPAv75uIy4vqTCIBhYDCo9l/8ji2sScr47ivrJSSWnyW2a7bVzFMtID1nQtLls
	 P9YRFf/iziogXi08k21k3MUVxXTxBugP8jsoUWtsXUb3H6XLUI8IHs9nfG/1fC0dW8
	 ih/Fp9z7zB3Ww==
Date: Mon, 07 Dec 2026 13:43:45 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207134331.952105-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 366d2cd60739b54bad6a7c5be1fcf029dccdbb17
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

drbg_seed() asks the jitter RNG for entropylen bytes into the second
half of entropy_buf. When that read fails and the failure is
tolerated (non-FIPS mode, or a transient -EAGAIN during a reseed),
the code still doubled entropylen and fed the full range into
drbg_hmac_update(), even though crypto_rng_get_bytes() never wrote
anything into that second half. jent_read_entropy() returns early on
a health-test failure before copying any bytes, so the region holds
whatever was previously on the stack.

get_random_bytes() already fills the first entropylen bytes
unconditionally and meets the seeding requirement on its own, so
this doesn't appear to weaken the DRBG output. It's still reading
uninitialized stack memory as entropy.

Fixed by only doubling entropylen when the jitter RNG read actually
succeeded.

Fixes: 8f7977284331 ("crypto: drbg - ignore jitterentropy errors if not in =
FIPS mode")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified with a standalone reproducer of this control flow under
Clang MemorySanitizer. The unpatched version reports a
use-of-uninitialized-value when the jitter RNG read fails in
non-FIPS mode; the patched version does not.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/drbg.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/crypto/drbg.c b/crypto/drbg.c
index d66c7211d6bb..f706a54561af 100644
--- a/crypto/drbg.c
+++ b/crypto/drbg.c
@@ -296,9 +296,11 @@ static int drbg_seed(struct drbg_state *drbg, const u8=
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
+=09=09=09}
 =09=09}
 =09}
=20
--=20
2.51.2

