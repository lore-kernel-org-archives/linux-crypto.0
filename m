Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263681;
	b=FZsBDsxkWlwURC2SKURdojUWeQRjUMVR+D5p8kpDkgoDOWXC1jDEiFt92cf4u1QDgfpi
	 uzYCvoSpZbI+NZtDC9gB1dfwMFiJfkjxmPsqxozVhvozdU0a3U7Q7M1aHRt29KefEA3pi
	 E9e9QxVhpqy18rLAEUSU30nA5DPIxdvnnFiICLPp73BFFX8JWoPQF8RexxcRhMuhliGKQ
	 imORRrjx29bqSItB77xm/oYVRAXRqkIkYmPU1aZVF1NEG6vcQU0onQDPQe51Zi4/X8OLz
	 Lu9bLaOUx8e/NckR//1mQBClPFJZEM3+Qm+Z4gVb0IdN3X8Tf+Z4iEOOvr/9MHJiC2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nv4bBI2nQTnAQa7VVyNNtpM5P6KUCDHBGIEl1IvOK2c=;
	b=AAywXZpnUaNkix8vNpbzJq/m4nU6us8GUQOyAOdeYoM5yePgT7OydS/IiV4wxEY/Sgkd
	 v3ajVKncrRTfxvUTeh+6xYV3IkPc58u1wITM4l6awKHesWhtoqMldu9G9BoN2RefNVOGi
	 b2brOfsGAVEE7Nocqgvf4ApMpCTOYgrHrQX23zpNI5F9lVWSzETRHbOawnXYXldv0C3+j
	 6DwZwhz+DpHc5DOGW/NMzdClI656/K2lBya1KHnhMofBI44AOA3B6dKSRN6WRtE9p/viC
	 F2XifKrhHykEeMdHYt4/tp7WcbupkgN20N+Njnax3Ar/NbgCewdnSqnm88lPPPY3vZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SwaIp3z;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA81606A333
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA81606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SwaIp3z
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03eeda984so74777645ad.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263680; x=1796868480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv4bBI2nQTnAQa7VVyNNtpM5P6KUCDHBGIEl1IvOK2c=;
        b=0SwaIp3zdF4hbxI3eaby7B7e6Dbk+tTcZRkfRhFiIsiqMDNVd2mZTDW6O7yrmqPmBl
         y8lyw+y/IA5+y6kYcvwWWm66HZXtKrntf3LcEXbIzttvVtyMIxyMFn79AsbNJD1zqf+V
         wZpNTAQ6NnBoAXRzZp02OADT9+MJ4baVJovy/EHBiiAQ6bv3m8TZh3Wj78rvKa9wrehz
         xzGzHNiec8OX7AuGrNyhDOPvbuzZiPSOFJ6mOBzMoDj2km11rHS7ruyxhK5hPVq910Yh
         mbnQOVpnJ8FMS3cUj9glx/qRH3SyJFNToAPb6GboB9slFcBn4wrVoErH6v8ZuO3AIzxJ
         WVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263680; x=1796868480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv4bBI2nQTnAQa7VVyNNtpM5P6KUCDHBGIEl1IvOK2c=;
        b=F+GdWviO0Ns2JFOyfaobtCeBlUHK0JzT1ph9H1cyMYfJTrg5TR4o931iix+Mv7p4UR
         FX/50/0EfqPtJOAB255pNxnU8g5o23Z2arJReidJOpr7oG5PqAlUXTomZuYpMEvDlWfj
         uM+FKlkrpMJkAuVb2qHGtQOKrsx4M8wMbYPaYpY5Xg4xKAHwjIfF2W6oXQiMriGW64gh
         gZhYCClrlmpm40mlSQpRAMTXFI+PC5lJTtFnacslAjs4ZikkbSbhpTku3nUmZaePPhFe
         e1p8DFTaqkOA05eYQRTkow3+0+T46Kqlvlricec+ennpu73GzAs+InZaZuhwa+UUWbHQ
         1hfw==
X-Forwarded-Encrypted: i=1; AL+hErGtIvqGkLWATLSoex0Gc4+8EgEfr/Uxma68GpQDi9NNOiz3pzpXfMkDy+j4/4mODv+BlIplUovWzwx6RLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y0WWUKAT3NTAdKd3FUzbO1cxePfCOXId1LE9441Nz/h4bcOHV
	pTIEpQiAgo4Nmu8JUBs2Yp1dHaoELbprUYlcnLj8EcAst5fa8a1GSnps
X-Gm-Gg: AZFdTZc3duUeifmxtOiaPtAVuAYHP6DBytZ7WB7YY2bHJIYKswLrP8Mbrk6Ou6eSAGK
	vn+gQNv9/MjP1drv4AxYnaM+GK12zULU1nve/9Yd0VW7fFrLO8SE0xz+nhBJ3yoAQTYVLdNxOi0
	puzun+X6/TBfcsLeJ0QXRpgGM/NETYPU6uNU3zTARb+l/pT2VlnGJMlO9cQpy7a8GeTR6LmEl3J
	BZJ8jgovZatNLHs9q5EQKvOFJXBunnGNH/nGStjH7No10JKGX6sSQLlKydKxoPX/lwnWamy/r/+
	+B847iuCnu2fAGe2Rrmq5fDamdhtqW58CwBm+BSNoq0IRW3tWqwSUX+ItmgrOf8xLJ3OyZ5Uvpc
	lzo7I1ipB7G+P9qICty0fjZoJehZjxRGyTpOXcLOUf1TaY9gFQQKj9dBSSGuDwIPd/CoLXQNW94
	3A6W/lhsQWk+ETEBQEqFdfAKhQO4EWdU0K4mbPQhLcSfyjfplnASy+ulI+jXLGYWnjxPO5EKI96
	6JpDLeP3fnv5As0VcqOCLACsh+C437Rst0+7UYXZsF+z2gzC2ihQugETcCcrMBZespOr5wihwgS
	sU868M/QLBat8x7LdZ9LZ54Xi68O3P+RU3v+WHo0b6/bnYSL9RUVjOhgk5rh0jcvC07/CVmYFco
	p+3iUAYuyWiKN4bp8jf3SjCqJcBMT0/NC7pPH6XLw7kJobtX1K+xn2oyOrK4G+oTFtp1M8T15KG
	cIwA==
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr464920865ad.37.1796263679933;
        Wed, 02 Dec 2026 18:07:59 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:59 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 7/8] crypto: cesa - do not step empty hash operations on the non-TDMA path
Date: Wed,  2 Dec 2026 18:07:32 -0800
Message-ID: <20261203020733.260995-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

On engines without TDMA (Orion), mv_cesa_ahash_std_step() trims each
step of a non-final update to whole blocks and leaves the partial tail
for the next request. mv_cesa_ahash_std_process() asks for another step
as long as source bytes are left, so when an update fills its last
SRAM-sized step exactly and fewer than a block's worth of bytes remain,
it steps once more: that step trims its data to nothing and starts a
zero-length MAC operation, which corrupts the hash state. Multi-part
hashes whose update ends that way are wrong, one-shot digests are not
affected.

Once less than a block is left on a non-final request, complete it and
leave the remaining bytes to the cache, as for the last step.

Fixes: f63601fd616a ("crypto: marvell/cesa - add a new driver for Marvell's CESA")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/hash.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/cesa/hash.c b/drivers/crypto/marvell/cesa/hash.c
index 6fcd78427b71..b51315cd01df 100644
--- a/drivers/crypto/marvell/cesa/hash.c
+++ b/drivers/crypto/marvell/cesa/hash.c
@@ -297,10 +297,23 @@ static int mv_cesa_ahash_std_process(struct ahash_request *req, u32 status)
 {
 	struct mv_cesa_ahash_req *creq = ahash_request_ctx(req);
 	struct mv_cesa_ahash_std_req *sreq = &creq->req.std;
+	unsigned int left;
 
-	if (sreq->offset < (req->nbytes - creq->cache_ptr))
+	if (creq->last_req) {
+		if (sreq->offset < (req->nbytes - creq->cache_ptr))
+			return -EINPROGRESS;
+		return 0;
+	}
+
+	/*
+	 * Less than a block left: keep it in the cache for the next request
+	 * rather than stepping a zero-length operation.
+	 */
+	left = req->nbytes - sreq->offset;
+	if (left >= CESA_MAX_HASH_BLOCK_SIZE)
 		return -EINPROGRESS;
 
+	creq->cache_ptr = left;
 	return 0;
 }
 
-- 
2.56.1

