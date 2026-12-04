Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372326;
	b=Yn1t+4gUzpcwnWGYK4TeBPDuFYJgTGlA/fZj+CtOfBQ7L6t1O3VvoGoVG9E0sCV26HFl
	 UQIH6XNzAupelfZfXMaSkfjuMbvns3F/+XNiynbfZoDvbIeBmNOniYmcHKuWpBeppWBEx
	 nrxCy7Z2IIiQif2OeHzn5suUzb5CzluOzpvEiyXmT7QWisH0Xz0IlRBEnzSM4uWAekhU3
	 klCgLRLp5VVf+ZhF0nl5kOFn2IFlNVCv8qqkCjVNJmPXOS2U1w9UvW5H97IerTWAAhuhF
	 1MvXNEdOzbFRTb9k4d/mRRvVseTyeiVCIvT7eDGWEiE2jLKvG/BjauhJcMtapraHo/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372326;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i7UKTjueftqCzFHGMfkz4/UFwWk02ZRF74IPKNLvrRM=;
	b=PQb4z0wTgZjj5t+cpsgeuye2kYlMt6i8SSqWaopBY/IFZeFL7XfGI5zwmKXmCpWT5otH
	 Rf64cwHTuJZtwISgQFfCmc2E5SsbiDXuFYSUD3xEOkNnjksgKFhs/wFtFSg2u06y9A49I
	 Q0IPlTEk7fdh35JTIzUAHucSJQJy872nTQWyuwSVb4taBXAWtiH60PxpAEMc/C1VG5+eg
	 4Zfv9OjbTV7l1YWmETitHMc8dRbzzMDMSIoTivlNmNexMbNZgA/36RZhlBC2VqL9FEnj+
	 c6cboD8GzakkSa+G07tLoETEjLl0ByGxvSwFEHrg3hnqf+y+uD6cBk/Xp/EWprlM0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=AZiCy7bg;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F38606A322;
	Fri,  4 Dec 2026 08:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=AZiCy7bg
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796372314; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=i7UKTjueftqCzFHGMfkz4/UFwWk02ZRF74IPKNLvrRM=;
	b=AZiCy7bgPX9+zaCT42jyDgxhONGw7KwAY1KG2wUOz7wRK9xP7XAOqpudM7xnzlMTk5KYuNQw+wfmwXON4epZF4t1OeX1jjmXG3H+sC9klA8mmGYZP3S7AKqGgiQDQFMwUvd4nBVPtE5iVegSgwyS1J907HDF2lor8CHpecyJSTo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0458374|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0320322-0.00244579-0.965522;FP=12648481286662608244|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kGQk-fs_1796372313;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGQk-fs_1796372313 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 16:18:34 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: scomp - Bound the single-page source scratch buffer
Date: Fri,  4 Dec 2026 16:18:33 +0800
Message-ID: <20261204081833.32720-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

When a non-virtual source scatterlist cannot be mapped directly,
scomp_acomp_comp_decomp() copies it into a per-CPU scratch buffer that
is exactly one page (alloc_pages_node(..., 0)) yet passes slen straight
to memcpy_from_sglist() without checking that size, so a multi-entry
source totalling more than a page overruns the scratch and corrupts
adjacent kernel memory.

Restore the source limit dropped when the scratch was shrunk to a
single page: at the top of the function, reject a non-virtual source
longer than a page with -ENOSYS, mirroring the destination side.

Link: https://lore.kernel.org/all/20261128145056.78807-1-fangxy@xiaopeng.com/
Fixes: 2d3553ecb4e3 ("crypto: scomp - Remove support for some non-trivial SG lists")
Cc: stable@vger.kernel.org
Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Changes since v1:
  - Moved the bound to the top of the function as a single explicit
    contract, dropped the mid-function bail (and the added out: label
    and goto), and used -ENOSYS to match the destination-side limit.

Boundary analysis:
  - src_isvirt is true for DMA/non-DMA virtual sources; those take
    src = req->svirt and never enter the "!src_isvirt && !src" scratch
    branch, so bounding only the non-virtual path cannot reject them.
    req->src and req->svirt share a union, so the existing
    "!req->src" null check still passes for them.
  - Hibernation (kernel/power/swap.c) is the concrete caller that must
    stay served: non-DMA virtual sources of up to
    bytes_worst_compress(UNC_SIZE) (139333 bytes on 4 KiB pages) run
    through req->svirt, so !src_isvirt leaves them untouched.  zswap, an
    SG decompression user, stays within entry->length <= PAGE_SIZE.

Testing:
  - QEMU/KVM, KASAN probe build on d998a300b881 (7.3-rc7) with a
    built-in lzo trigger and WARN_ON_ONCE(slen > PAGE_SIZE) at the
    scratch copy.  Baseline: a 2-entry SG source with len0=2048 and
    slen=8192 warns at crypto/scompress.c:239 and still returns 0, i.e.
    the one-page scratch is overrun silently.
  - This patch: slen=4096 -> ret=0; slen=8192 -> ret=-38 (-ENOSYS) and
    the probe no longer fires, so the copy is refused before it happens.
    A single-entry SG that is directly mappable at slen=8192 goes from
    ret=0 to ret=-38, pinning the SG contract where there is no
    overflow.  No new WARN/BUG/KASAN in dmesg.
  - Hibernation shape, unaffected: non-DMA virtual source, compress
    slen=131072 -> ret=0 (cmp_len=131590), decompress that back with
    slen=131590 -> ret=0.  Herbert's unconditional check turns the same
    compress call into -ENOSYS, which is why the bound is scoped to
    !src_isvirt.  This is the acomp call shape, not a full
    suspend/resume cycle.

 crypto/scompress.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/crypto/scompress.c b/crypto/scompress.c
index de54227203ce..1c36141fcd40 100644
--- a/crypto/scompress.c
+++ b/crypto/scompress.c
@@ -186,6 +186,9 @@ static int scomp_acomp_comp_decomp(struct acomp_req *req, int dir)
 	if (!req->dst || !dlen)
 		return -EINVAL;
 
+	if (!src_isvirt && slen > PAGE_SIZE)
+		return -ENOSYS;
+
 	if (dst_isvirt)
 		dst = req->dvirt;
 	else {
-- 
2.50.1

