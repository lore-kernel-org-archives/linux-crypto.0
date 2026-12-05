Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796482501;
	b=S9BDkkONyeqZAy/jvojf18J4/WKNKOW4FP/0kDApVjniUxU9YAQ4hXUKZ7QVgrFWP5ym
	 yJRS28M+ErghAPjpkJY4yeFJIIOr5HcEYDmiz36hFb7q2g1r65451fLj45FdWZQaQYKie
	 lJRzTAOYtZKMJKB/jWFNb62NTluhHbzfBOfRe/A0w2XUTFQ0MtQV9vp0k5xCHmWcwFoVa
	 megRvkykUmCs9biBjc7pkMmCNRCuCmIBCtvO84ahAaCDWFgHBUvyClOk+ypvA5wJcneBt
	 z4KzcxJrq+FkS8jSnPEe8Rv9N65lDqSNjpG1L2LLkqGZri1XrXWUs6eFf1H2Rafn0Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482501;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3k7vwFlBx7LwN+8yNIhvwo59UVrQ+GKR8yjddn7sz0=;
	b=LXT3YkbLMHOkyEsBccF2Xshc/DqbbclhI4frFLLC9jpmBdXU0/4E0w1yTiNY56njFwKF
	 kCInx1A/bvJ4g1ZVVkBsb7Nh8XqBu5xTxe7ncbOCs2/eqbEFHuAcPyEmAqkiPwCnXw1oJ
	 FzY98ucCNjE4AvsaBRYQ2dMzoN3SV26j89b+ueVwnScjDxozAYci1YCLhrbNcy4+bxQh5
	 GeG73HNFGfERVbX/QF0qxoQChr8v+M6HoRDzOz9BGkUipHL/DL808CWGn4najYTYUHe6z
	 eAAIA9dqLwF/lfZ+U1cYHKg5h6r+egRjj+geZSomMxgqjZXSjJNJs1bBCEPzaf3YbYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uvql01m0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6E6606A322
	for <linux-crypto@vger.kernel.org>; Sat,  5 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uvql01m0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796482500;
	b=1glq5aZGufA3pDmZgY4qyri2NB+fcIAuxzL80y1eBTPtBg5uOzxIs3ne++MSpfAzDaSb
	 3wohYbzjP5qRLUaWW5186Zf3BUHatapzWqI22nAd9BKMPqQ5pHoWuQymQ2mInwvYXXQQl
	 be9MyotU1uxEpXVxYNX3QCyzAUOb7w9et8ycG9MNdbj5P6SyEfUre/6Geoimqop5VOE+4
	 ru0PZsc7FaSCS3prKuE2VJn3uVy5+k6/nIzYIaCKYFjFyX+osyO9fcHyp2uUiBXLdu1AK
	 SOA9GX9n35T9dBavAmWE47z31zCAMCs/mhhPmZ/hxdL8PMZM4yb32DMvbPQA4vlwjXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796482500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3k7vwFlBx7LwN+8yNIhvwo59UVrQ+GKR8yjddn7sz0=;
	b=tcK/yI91p/+DESQAJO4sPh99sOXSspRD3EVRRH0X4IuldhuCYPW82FW71yp5zIs8csWn
	 Tg2tFU0E+qYDF4rTnsPn/D5z1jStjSoU09XffDvCXLUj/hkjyPWObFsyvWk1ASFARAiNU
	 y+DXEjNnTfQp3jhU5lHJg0lL2C2MdfME6zhPOewnsllko1OoeApc0+zB63grZobLDnwuj
	 /MTqTjmgp0G8yvkiia4aj4wC/+FsARz23+M5yVBkoXFL2WYV29wqTfFaSQHpM3OClSH+1
	 Hyyw64K4kvyCs43EiZe1Q+ZQkBg1xxbBpq3RsT3cggfSBzZYAQNYOj5oqvHu1+XxXJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1396B1F0092B;
	Sat,  5 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796482500;
	bh=y3k7vwFlBx7LwN+8yNIhvwo59UVrQ+GKR8yjddn7sz0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Uvql01m0jCWERrhV2NY2fraodX8uAymtb955zindRbSJcTMWB+LKdXwTuHrmZ2toS
	 9Q4A5OdtOMKWe+RODuyBgnEUSr9H0kfUgfiFrUnM/P3VLRNlsY1dMemLFlLiYSpoH0
	 JS9+535aQ6we/IZvVlhONeodbKFyJYnxWexO+o4uORTEIU0MOtaYDYdQruNObf/nG2
	 uQHXSfXMd+WMe0oUtXch3VgzzoGcrUvmKQZTVeP+nUqajoZWMPXvD9DaQb+Kk6gVKm
	 vPoJfiXSZHcBTuzHWsIvIlbRBjVlhcCUW1+3uMpn+IBR46ComLqLXBAdJPeK6z1G4I
	 bh+59Yrqc9NcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 876CC50371;
	Sat,  5 Dec 2026 14:54:59 +0000 (UTC)
From: Rani Hod via B4 Relay <devnull+rani.hod.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 16:54:44 +0200
Subject: [PATCH] crypto: tcrypt - restore request length in multi-update
 ahash speed tests
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-tcrypt-ahash-nbytes-v1-1-6ab5355c2ba0@gmail.com>
X-B4-Tracking: v=1; b=H4sIALMlFGsC/x3MQQ5AMBBA0avIrE3CBMFVxKJ06GxKOo1oxN01l
 m/x/wPKQVhhLB4IfInK4TPqsoDVGb8zis0GqqirqWoxriGdEY0z6tAvKbKi7ZeBmp6IbAe5PAN
 vcv/XaX7fD7jMyyBlAAAA
X-Change-ID: 20261205-tcrypt-ahash-nbytes-d8b9248222d6
To: "David S. Miller" <davem@davemloft.net>, 
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: linux-crypto@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796482497; l=4407;
 i=rani.hod@gmail.com; s=20261205; h=from:subject:message-id;
 bh=QIAcB4ayQGkXTrwkhA9FRxNDthlSaRJ1mEd1dzIOe6U=;
 b=F3e99bFRPcXDc5TMnvrf6kFZ5MgvI99ILfhr6wEktiqJxVb1UyRIWgfqYjRItnelHTX/XbMhc
 g5HTR5VXLo2CNhzO6r0S2NFCQ7J7fffVk03A264WFtWAvCQSj1yZ+xq
X-Developer-Key: i=rani.hod@gmail.com; a=ed25519;
 pk=msKXubzoM08p8l4HL893riqpqYVT0Ju8EW8Df0H3xJQ=
X-Endpoint-Received: by B4 Relay for rani.hod@gmail.com/20261205 with
 auth_id=1754
X-Original-From: Rani Hod <rani.hod@gmail.com>
Reply-To: rani.hod@gmail.com
Content-Transfer-Encoding: 7bit

From: Rani Hod <rani.hod@gmail.com>

Since commit 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in
API"), crypto_ahash_final() is an inline wrapper that sets req->nbytes
to zero and calls crypto_ahash_finup().

test_ahash_speed_common() sets the request length once with
ahash_request_set_crypt(), and test_ahash_jiffies() and
test_ahash_cycles() then run several init/update/final rounds on that
request. The final() at the end of the first round clears req->nbytes,
so every update() in later rounds hashes zero bytes. The results are
still reported as if blen bytes had been hashed in each round, which
inflates the multi-update figures (plen < blen) by up to two orders of
magnitude. The single-update cases (plen == blen) go through
crypto_ahash_digest() and are not affected.

For example, sha256-lib under QEMU (x86_64, TCG), "tcrypt.mode=404
tcrypt.sec=1", in bytes/sec:

  test  block  per update      before       after
    15   4096        1024  1652248576    46739456
    16   4096        4096    49266688    52375552
    20   8192        4096  3241795584    52166656
    21   8192        8192    45522944    54394880

Tests 16 and 21 are single-update cases and serve as a baseline.

The cycles mode (tcrypt.sec=0) shows the same: test 15 went from
1 cycle/byte to 92 cycles/byte, against 106 cycles/byte for test 16.

Restore the request length at the start of every round. In
test_ahash_cycles() this is done before get_cycles(), so it is not
counted in the measurement.

The problem was found while testing an out-of-tree hash driver. A
counter in the driver showed that a whole tcrypt run issued only as
many update requests to the hardware as the first round needs. The
analysis, the fix and this changelog were prepared with the help of an
AI coding assistant (Claude Opus 5.5) and reviewed by the submitter.

Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Rani Hod <rani.hod@gmail.com>
---
Testing: x86_64 defconfig with CONFIG_CRYPTO_BENCHMARK=y, booted under
QEMU (TCG), "tcrypt.mode=404" with sec=1 and sec=0, with and without
this patch (the numbers above). crypto/tcrypt.o builds without warnings
with W=1.

A backport to v6.18.64 was also run on a Banana Pi BPI-RV2 (Siflower
SF21H8898, riscv64) with an out-of-tree driver for the SoC's hash
engine, "mode=400 alg=siflower-ce-sha1 sec=1". For each block size, the
multi-update tests now report lower throughput than the single-update
test, as expected, since they hash the same data in more calls; before
this patch they reported higher throughput. The driver's count of update
requests sent to the hardware (418263) matches exactly the number
expected from the reported opers/sec of each test.

Not tested with any in-tree hardware ahash driver.

The bug only affects benchmark output, so I have not added a Cc to
stable; v6.16 and later are affected if you want it backported.
---
 crypto/tcrypt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/crypto/tcrypt.c b/crypto/tcrypt.c
index e6834bdde9b99232134c82e04e0270ccf8e1df10..2a137d63476f3bededd62eee048f63cd7bd746f1 100644
--- a/crypto/tcrypt.c
+++ b/crypto/tcrypt.c
@@ -763,6 +763,8 @@ static int test_ahash_jiffies(struct tcrypt_ahash_request *treq, int blen,
 
 	for (start = jiffies, end = start + secs * HZ, bcount = 0;
 	     time_before(jiffies, end); bcount++) {
+		/* crypto_ahash_final() clears req->nbytes, so restore it */
+		ahash_request_set_crypt(req, req->src, out, plen);
 		ret = do_one_ahash_op(treq, crypto_ahash_init(req));
 		if (ret)
 			return ret;
@@ -834,6 +836,7 @@ static int test_ahash_cycles(struct tcrypt_ahash_request *treq, int blen,
 
 	/* Warm-up run. */
 	for (i = 0; i < 4; i++) {
+		ahash_request_set_crypt(req, req->src, out, plen);
 		ret = do_one_ahash_op(treq, crypto_ahash_init(req));
 		if (ret)
 			goto out;
@@ -851,6 +854,8 @@ static int test_ahash_cycles(struct tcrypt_ahash_request *treq, int blen,
 	for (i = 0; i < 8; i++) {
 		cycles_t start, end;
 
+		ahash_request_set_crypt(req, req->src, out, plen);
+
 		start = get_cycles();
 
 		ret = do_one_ahash_op(treq, crypto_ahash_init(req));

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261205-tcrypt-ahash-nbytes-d8b9248222d6

Best regards,
-- 
Rani Hod <rani.hod@gmail.com>


