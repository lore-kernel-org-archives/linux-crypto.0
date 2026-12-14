Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227498;
	b=rwzGuBE16Wp6Ahlk/GtcK+BVhIzL2ymulH07ztIbnHrHMYHr8ZjrBCn5adC7y++afJG9
	 /L7TE2jRmvkFTLNX0TzakEjDkodd0sOk/n2uG3mAAnkdTK9M/uhqrIPNgRNXQSQCz+sZt
	 WHj9pC3tI8d6rjpKHPqqoQXp7bu9GcmkZS3oAvj33JxZUMc6LzzHU4eOdcBWl+3ZieJFg
	 1Venb9YpLGcidHYjRsRllB1+Q5ajAL6GTY5WA2hQ3A7tLHP5WZJN+3eBQ+LKtG30G1FPD
	 78CW2zwTsun0zxohoSe4+m1qYFYXj14KIwh1rwv+iXMuXRsxKfqKdprg0v/YTrHi/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e0WNpCPg1rr9oWhRx9SiYztDG/+WJpo5Erey0WSZrnQ=;
	b=ZrKJHqu0CX1nwifcTjJ621LAdMcuFm+3gGOmLHw8Warhs8RnYTnqNd8yBLB+WWGEmJRs
	 T/BlXLIvrZ7jWwVvYoZvfYkFgpi9gysd8rZMs/MjyLMpuzuiHJbITNehovG0oLOAcqrWV
	 bNeVrvEw+v8SMpDnOvEt+yAqyfSy6ZzWsc/kyuUHkAwkfjGmuG9Uq2+Sci/eAgDbRHuQY
	 sj+eq3b8eywFOmPQu5CwqaXBe7wj043Lfv+PvJ7uAZF60u6CbXIy8oFTCHNeNIRE08r1R
	 w5W9VAysmytlRpKmUGOxIoovFMefgzGO7fieObA+4KtTzRT31Vdd8vO68NRPbCOxwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=QqS27vKu;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46781606A31D;
	Mon, 14 Dec 2026 05:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46781606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=QqS27vKu
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-tblkt
	(smtpc-mxd-6df5d499bc-tblkt [2a02:598:96:8a00::1200:70f])
	id 56c13c69a8358ec3564fb271;
	Mon, 14 Dec 2026 06:51:19 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797227479; bh=e0WNpCPg1rr9oWhRx9SiYztDG/+WJpo5Erey0WSZrnQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=QqS27vKupTKKcWabHLNHq1liMM26dc4LJdnyM/C43RxGDfPW3Gv55Dl5hfly5/zTY
	 xtMk+NZvlrCXVGalDc9IRuiVCB7TWBTllbVPN9RUUhKL2PzqSz6dbSf5IMFDWpII1l
	 akx0Q2yFGGTK4U5HbJx2At2PZdxbGdhDiStTfwqmnDtcC+ZXdAf1DsdZTx2zU4Vhep
	 BfeRqfTpGow4Cm8jAAYr8AYK6bLRV+N3ER4VunyWft0yCsPhxws/mB1QB/7WGBh4/w
	 dSba9qgtSewiRnLoh4TiQfpMudqPytc8QMjjty5WATKH4Xx/cWAyxfuHzxwKsAl/xb
	 h0CCJnYDzAMjg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-gw9t6 (szn-email-smtpd/2.1.8) with ESMTPA
	id e1ffcc7d-c469-4f5b-8572-cb36f41ba68e;
	Mon, 14 Dec 2026 06:50:26 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: ahash - Fix virtual address requests of block-only algorithms
Date: Mon, 14 Dec 2026 06:50:06 +0100
Message-ID: <20261214055008.542404-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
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

Hashing data from a virtual address in several steps gives a wrong
digest, without any error, if the algorithm is block-only and does not
support virtual addresses (CRYPTO_AHASH_ALG_BLOCK_ONLY without
CRYPTO_ALG_REQ_VIRT).

Such requests go to the fallback, but the code around the call expects
a scatterlist:

- A buffered partial block is chained to req->src first. This overwrites
  req->svirt, which shares its storage with req->src, and the fallback
  hashes req->sg_head instead of the data.

- Without a buffered partial block, the bytes that the fallback leaves
  over are dropped in ahash_update_finish().

Call the fallback before the chaining. The partial block travels with
the exported state, so nothing else is needed.

Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
Found by Sashiko in its review of my mxs-dcp series [1]. The series
makes the DCP hashes block-only without CRYPTO_ALG_REQ_VIRT, following
what was done for aspeed-hace.

Tested on i.MX6ULL (v7.4-rc1 plus that series) with 3000 random
sequences of updates from virtual addresses, for sha256-dcp and
hmac(sha256-dcp). Before: about 2670 wrong digests. After: none.

I did not find a caller in the tree that hashes this way, and the
self-tests do not seem to use virtual addresses, which would explain
why it went unnoticed.

Not covered:

- aspeed-hace looks affected too, but I cannot test it.
- Block-only algorithms that support virtual addresses have the same
  chaining problem. I found none in the tree.

I do not know this code well, so there may be a better place for the
check.

[1] https://lore.kernel.org/linux-crypto/20261213231310.397182-1-tomaspaukrt@email.cz/

 crypto/ahash.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/crypto/ahash.c b/crypto/ahash.c
index d86c78f8d550..984b5429b4de 100644
--- a/crypto/ahash.c
+++ b/crypto/ahash.c
@@ -475,6 +475,10 @@ int crypto_ahash_update(struct ahash_request *req)
 		return 0;
 	}
 
+	/* The fallback takes over the partial block with the state. */
+	if (ahash_request_isvirt(req) && !crypto_ahash_req_virt(tfm))
+		return ahash_do_req_chain(req, &crypto_ahash_alg(tfm)->update);
+
 	if (blen) {
 		memset(req->sg_head, 0, sizeof(req->sg_head[0]));
 		sg_set_buf(req->sg_head, buf, blen);
@@ -542,6 +546,10 @@ int crypto_ahash_finup(struct ahash_request *req)
 	if (!crypto_ahash_block_only(tfm))
 		return ahash_do_req_chain(req, &crypto_ahash_alg(tfm)->finup);
 
+	/* The fallback takes over the partial block with the state. */
+	if (ahash_request_isvirt(req) && !crypto_ahash_req_virt(tfm))
+		return ahash_do_req_chain(req, &crypto_ahash_alg(tfm)->finup);
+
 	blenp += crypto_ahash_reqsize(tfm) - 1;
 	blen = *blenp;
 	buf = blenp - bs;

base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.43.0

