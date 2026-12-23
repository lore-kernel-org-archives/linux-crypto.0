Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004901;
	b=GyJfQs2j2UE+eK+0zuv2BfBS6qgV22f+8Y+g/Yq73+SlA7pi6xa4UJ88dp5Dd5a2gAEF
	 zh/Ed6WtDiVDIumBh9yXZKPcjvS/M22g/kJisqsxJpvDO3WxIMyAlCm0WGXQPCOFVJAha
	 lOdOe6legFek5lGHH3ocOn8fIrVRLxDJ40x4zOt8ZsK70hrfEaomS/zqW19F7/coLhCdD
	 MpZCfbKfZHa74TfoF0RAZCWyV4SGzYrmQCzFPU/+WLHjZoqEieeBUN6xdTgNW9MX5wmvh
	 HBm5GfD66WOTIUwRd0hrNZIYlrS9ItiLfhlknTDkBflVAHl+G302wKyY6/PtIuh+ARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j/qff0LcA5+KdRCnqVIWlj3is5pgsFegf/PAqklta+c=;
	b=J/vBnOEsSElvd5s6/7vTaeTglEDuvPXbgTLUZKYETyt2HDXWrqIiiFJ8pfnIWap1+a8N
	 HFqugZqJqeMIEjWQHGj8w14DgtL+yqchPnsOlT3cETaz3tkL/hEX/srgmvru9fr3Zst9C
	 lOnWlBbCgfctA3xxDwJ8T+OkwjRTWcTLngjzmpJFpKcV86DPbqhAT5bBOj/EONHSGyzDF
	 Dl1Gdwhi32vRr6f2xtEQpIsIPUNfJ0u3+z8pQZV0laRYsYRYrvhO/x36sZcctCJkBEWcU
	 ZbH/bJlkujxmixxI8/7OeJbpubis3jU55JPzQqsP7XlaABax0sD1xxvw9xFFxWgy74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOMtnPgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2A0606A33D;
	Wed, 23 Dec 2026 05:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOMtnPgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DBB1F000D9;
	Wed, 23 Dec 2026 05:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004900;
	bh=j/qff0LcA5+KdRCnqVIWlj3is5pgsFegf/PAqklta+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOMtnPgxQKd23heYIYlwKTKpEX26xXxWAwSqGu8QcRAkEUW0zCC5tjYtbr9Bi8nmA
	 zAR4Ek/tdz/zAt43/N/e7Xt2QoWQ0M9uoocNlu5FsQxAtQvG2DcrG2nO7kD9I34WqV
	 ZKWndbTg1JkX1fCdGP4kGFu+HkJGwgWbb6PTeaNVhbtV8W4Znzqfb6BPbDQbN8hJ6z
	 HjHG879Tm2MfqAHOQN8OGSQ/z+xGsMPxjQ3ACn+GOCIZ/O+EQ/Zuxwvu6oMOue+baz
	 +zTNXgVqrOYg+zzkSDvn85MQZ0vD6hqw26aPFc1DU/c2+WydEv3kZ9l0Fyvxa8Zr3Q
	 oWmDfp6svKz2g==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] crypto: hmac - Prioritize HMAC library over template instances
Date: Tue, 22 Dec 2026 21:47:10 -0800
Message-ID: <20261223054711.170101-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223054711.170101-1-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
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

The "hmac-*-lib" crypto_shash algorithms directly implement HMAC without
using the "hmac" template.  Currently, these algorithms have the same
priority as the underlying hashes.  For example, "hmac-sha256-lib" has
priority 300, the same as "sha256-lib".

This makes them tie the template instances if those get instantiated
too.  That's undesirable since it can make the less efficient template
instances be used instead of the proper direct implementation of HMAC.

Of course, normally the existence of the direct implementations blocks
the template from being instantiated.  However, it's still possible for
it to happen, e.g. via a user requesting "hmac-shash(sha256-lib)".

Fix this by bumping up the priorities of the direct HMAC algorithms to
be above that of the underlying hashes.

Fixes: ba8ee22a7f92 ("crypto: md5 - Wrap library and add HMAC support")
Fixes: 8bc79ab67d78 ("crypto: sha1 - Wrap library and add HMAC support")
Fixes: e0cd37169103 ("crypto: sha256 - Wrap library and add HMAC support")
Fixes: 469acaa12502 ("crypto: sha512 - Replace sha512_generic with wrapper around SHA-512 library")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/md5.c    | 3 ++-
 crypto/sha1.c   | 3 ++-
 crypto/sha256.c | 6 ++++--
 crypto/sha512.c | 6 ++++--
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/crypto/md5.c b/crypto/md5.c
index c167d203c710a..125b187c81987 100644
--- a/crypto/md5.c
+++ b/crypto/md5.c
@@ -196,7 +196,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(md5)",
 		.base.cra_driver_name	= "hmac-md5-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(md5-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= MD5_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_md5_key),
 		.base.cra_module	= THIS_MODULE,
diff --git a/crypto/sha1.c b/crypto/sha1.c
index 83eb405f011f0..203c513e42fe9 100644
--- a/crypto/sha1.c
+++ b/crypto/sha1.c
@@ -204,7 +204,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(sha1)",
 		.base.cra_driver_name	= "hmac-sha1-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(sha1-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= SHA1_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_sha1_key),
 		.base.cra_module	= THIS_MODULE,
diff --git a/crypto/sha256.c b/crypto/sha256.c
index a27fc5ca1f92d..30064147a954a 100644
--- a/crypto/sha256.c
+++ b/crypto/sha256.c
@@ -362,7 +362,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(sha224)",
 		.base.cra_driver_name	= "hmac-sha224-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(sha224-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= SHA224_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_sha224_key),
 		.base.cra_module	= THIS_MODULE,
@@ -382,7 +383,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(sha256)",
 		.base.cra_driver_name	= "hmac-sha256-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(sha256-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= SHA256_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_sha256_key),
 		.base.cra_module	= THIS_MODULE,
diff --git a/crypto/sha512.c b/crypto/sha512.c
index 4551f4bd31830..408c2af29bd81 100644
--- a/crypto/sha512.c
+++ b/crypto/sha512.c
@@ -368,7 +368,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(sha384)",
 		.base.cra_driver_name	= "hmac-sha384-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(sha384-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= SHA384_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_sha384_key),
 		.base.cra_module	= THIS_MODULE,
@@ -388,7 +389,8 @@ static struct shash_alg algs[] = {
 	{
 		.base.cra_name		= "hmac(sha512)",
 		.base.cra_driver_name	= "hmac-sha512-lib",
-		.base.cra_priority	= 300,
+		/* 10 above hmac(sha512-lib) */
+		.base.cra_priority	= 310,
 		.base.cra_blocksize	= SHA512_BLOCK_SIZE,
 		.base.cra_ctxsize	= sizeof(struct hmac_sha512_key),
 		.base.cra_module	= THIS_MODULE,
-- 
2.56.1

