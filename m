Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543956;
	b=jBQTOghTk9LQmp4UVnQ4k70hb8NLr4QCnLU/97d860OoHHtVhLH5ji9WAmskb/gwtQ/+
	 1bxXoip/NVLYj1bInzDo4640MBXO52JA+cnJesaoZKNElxxeJbNNEvDFS/qFwjg7a7NQ1
	 +OFTOJelbH7aYY/IJpiNm4/D8LnKJrl2PSNXo/KNFaWfBWDEFDLwn47e2rFihn7Fgd/1G
	 2CHcGin/kp94rV4ZqKIgONq0vvA8DVqFLKSkjJIU4Shn7tn8W9I/JvofIo4BiCsarRYyi
	 yHUs2AwKBYCSaaCD4ihQpc6ZvMvKHc0HgaNYdhRQ72+cdLXfZjCCNaJFzvleXQevGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543956;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xjBWRI3JBhsHQJyYajSfzpYz7JvyHuEzutFf2FEtH6w=;
	b=aNUX9hT4+CFv+f5DoZPNLEHBbfGplbWVyzxDPbmMC7ZyRy2ZX3cCF+aivi4iMkTwVpwN
	 L59mAWlvhNSVbJ6jMfsR2IlTY4KHqqa2FcvwYo3ndoLyIpvnDgRid4te6J7nuPkQ7mX7v
	 LuE2hX7MZsr3nvUqwunR86Ydw+rA4eUI/uptPPo3xfrJhiKm2f7d+C+xCC4z08XP9Hr1E
	 BV7mUOUEEeVdZ4OWx+MQDgNska7TvqGvWZp6E0cf7B81jPq2++3hztyDKyCa0PWFjD8rd
	 I6DkAouK74ZQhy0bzHHiI/P50hneF98SfUCm7hIcXzjc4tvBSCOI18EeMA9SxC25myQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yz+x2Mnh;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145FD606A68E
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 11:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145FD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yz+x2Mnh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xj
	BWRI3JBhsHQJyYajSfzpYz7JvyHuEzutFf2FEtH6w=; b=Yz+x2MnhU7DcQr6HXT
	b/4nGtNefdcamqyCPoFv55rWYKkPtb7bhHBbprhsRDyqJT40RKDn27AGuh3qkj/g
	gUvGEB55QEDuDh0j390kKGgofl0pqQ3K74U0Ppeq02HSbUhPA6R5R88OTVwxBaCJ
	9O3Uq+UL19vVPRBtEbuURWBnE=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wB3fJUhmjNr6AnIRA--.17781S2;
	Tue, 29 Dec 2026 19:31:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: af_alg: account skcipher TX pages to memory cgroups
Date: Tue, 29 Dec 2026 11:31:44 +0000
Message-Id: <20261229113145.3637415-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wB3fJUhmjNr6AnIRA--.17781S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw45KryDGr4kurWrKry8Xwb_yoW8GFykp3
	93tr1UAFZ5t347ZrWIqas8Ww4xA395GrZ0kFWxXFyYy3srWryUKrW2ya1UAF4fAr93Gayr
	JrWq9w42gF4qvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UhZ2-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwJWZGszmiIBVgAA3I

AF_ALG skcipher sendmsg() allocates pages for TX scatterlists with
GFP_KERNEL.  A process can retain these pages with MSG_MORE, but the pages
are not charged to its memory cgroup.  This lets an unprivileged caller
bypass memory.max through the allowed AF_ALG skcipher interface.

Use GFP_KERNEL_ACCOUNT for the pages so memory cgroups account the retained
TX data.

Fixes: ffdd2bc37895 ("crypto: af_alg - Remove zero-copy support from skcipher and aead")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: full x86-64 bzImage builds; QEMU baseline and patched runs with the
        same UID 1000 workload and a 16 MiB cgroup-v2 memory limit;
        git apply --check; scripts/checkpatch.pl --no-tree --strict.
        Baseline retained 48 MiB with no cgroup OOM event; the patched run
        reached the 16 MiB limit and recorded one cgroup OOM kill.
Reproducer and logs: https://gist.github.com/shaos26/e4378304afb9095b2598a068d31b5c8f

 crypto/af_alg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index 097e20abc9871..3ba606d3eb16c 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -1085,7 +1085,7 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
 
 			plen = min_t(size_t, len, PAGE_SIZE);
 
-			pg = alloc_page(GFP_KERNEL);
+			pg = alloc_page(GFP_KERNEL_ACCOUNT);
 			if (!pg) {
 				err = -ENOMEM;
 				goto unlock;

