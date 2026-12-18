Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605631;
	b=pJInqt1Hk84IIusvz9PU5mJtoKpGEwVfZFhKH09UC0EpiCY5PW8bd609rpWPyAFXc8in
	 ltkh7q8DEcjLN4HN09yYPPBrL2i7mi6abZ/ge5701+BTb23UaO8vHsQdrp5q8toXkPcBm
	 viZHUYkk7YzjAIoAY2xzuGYvwH9qqnmgkzJC/9cFHz87qBbMdc1NpcsE3CkgncEHIaAJK
	 RhqdmBzB/FPBqDihu40EqJ7P9pyWooX3y3lIvlIY98vtElAefcoQ5UXveDwerSApKqNKB
	 FSlEEsHtq4uN2Ay9bHmQGlumu3rOTXqz0MlSTEVhHDrUILPq+2Iv+lLx1wOHHq7E1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605631;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=gkzbA+n3x2nzmvcDaPv0olT8soTsAJ5rEf2z63uVmmM=;
	b=vntoyMnIDFvgGAqtMpEXsB68AD5nsrhc5axDbHL/4tJ5LEkGvK/riz2Z724Z6DGTNKQV
	 8Bt7baEs5Vpa5DPatUPeDIGleTvQUFYcs9tWoGa7WaEnIIMAw+om0/85hgM00krYyo5wh
	 pc9lD/m50YrBrxZ5ECWR2KqGLlQHJQG4R1C7qwBk7dZPXBu+ZEewZIgpPuXQR2J/Swnp0
	 hQRcgF72F03oowNpaB4Ahh86u63wcwbYHic9dJhwaY/leupxQhRUenqoE7TpIAm5CUovh
	 ezs3aze9z4orneV5u5SmzH3syaiKzmTjSDQDjag/tmLHf2/iel429Jp8c7A0Nm0RM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WL7FOYro;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A40DD606A32F;
	Fri, 18 Dec 2026 14:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WL7FOYro
Received: from jeffbarnes-ThinkPad-P14s-Gen-2i.lan (unknown [52.177.6.198])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8441920B716D;
	Fri, 18 Dec 2026 06:53:47 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8441920B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797605629;
	bh=gkzbA+n3x2nzmvcDaPv0olT8soTsAJ5rEf2z63uVmmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WL7FOYro2scONrxOc7dClLp/NkykG0AxN33UeyIArwgmJcuf1HNmZlcZ7+DSayF/0
	 XI/O0+40K4uKbRnRSUixsZBHFOCDvCLANYntiIXrrJK2XkrpdzBeRkdYlua/XVb0qT
	 jS0IPWDYhwq1i/AWGlXznfELeQjt/0mt0oBIH2qQ=
From: Jeff Barnes <jeffbarnes@linux.microsoft.com>
To: sahil.malhotra@oss.nxp.com
Cc: linux-crypto@vger.kernel.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	changwei.zou@canonical.com,
	meenakshi.aggarwal@nxp.com,
	tudor-dan.ambarus@nxp.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] crypto: caam - fix in-place RSA DMA mapping
Date: Fri, 18 Dec 2026 09:53:46 -0500
Message-ID: <20261218145346.3343476-1-jeffbarnes@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217105612.2428459-1-sahil.malhotra@oss.nxp.com>
References: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com> <20261217105612.2428459-1-sahil.malhotra@oss.nxp.com>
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

Hi Sahil,

Thanks for reviewing patch 1/2 and for offering to test patch 2/2 on
i.MX8M and Layerscape.

> 1. Is the test code available (a kernel module, a tcrypt/testmgr
>    change, or a branch)?

The exact test source I ran is below as an inline diff. It is a
temporary CAAM-specific test, not a tcrypt or testmgr change. It
allocates "rsa-caam" by driver name and checks the driver's request
context for the expected shared or bounce path, so it depends on the
CAAM internals from the series.

My run used a 6.6.160.4 backport of v2 and Changwei's prerequisites,
with CONFIG_DMA_API_DEBUG=y and CAAM behind a translated SMMUv2
domain. It also included the separate leading-zero iterator fix,
which matters for the case where the zero prefix ends at an SG
boundary:

https://lore.kernel.org/linux-crypto/20261119192007.786827-1-jeffbarnes@linux.microsoft.com/

Apply the test on top of those changes with CAAM public-key support
enabled. For a module build, add `obj-m += caam_rsa_test.o` to
drivers/crypto/caam/Makefile and build the CAAM directory with
`make M=drivers/crypto/caam modules` from the configured and built
kernel tree. Once rsa-caam is registered, load the test with
`insmod caam_rsa_test.ko run=1` from the module's directory. I ran
it built in: with CAAM built in, add `obj-y += caam_rsa_test.o`
instead and boot with `caam_rsa_test.run=1`. The test logs to dmesg
with the prefix "caam-rsa-test:".

> 2. If not, could you describe the scatterlist layout of each case?

There are six layouts, each run once without and once with
CRYPTO_TFM_REQ_MAY_BACKLOG. Both modes set CRYPTO_TFM_REQ_MAY_SLEEP.
Enabling MAY_BACKLOG did not establish that a request was actually
backlogged.

Each SG entry has its own allocated page, and src and dst point to
the same SG list. These are the sizes and page offsets from my run,
where dma_get_cache_alignment() returned 64. The test derives the
alignment-dependent lengths at runtime. The RSA modulus is 256 bytes.

Case                    SG lengths    Offsets  src_len  dst_len
----------------------  ------------  -------  -------  -------
single-entry-long-dst   [320]         [0]          256      320
two-entry               [128,128]     [0,0]        256      256
three-entry-long-dst    [128,128,64]   [0,0,0]      256      320
advanced-within-entry   [320]         [0]          320      320
advanced-to-next-entry  [64,256]      [0,0]        320      320
unaligned-entry         [320]         [1]          256      320

The first case used shared mapping; the other five used destination
bouncing. The third SG entry in the three-entry case was destination
capacity only. Both leading-zero cases start with 64 zero bytes and
have a 256-byte effective source. In the within-entry case, the zeros
are at the beginning of the single entry; in the next-entry case,
they fill the entire first entry. The +1 offset applies to the only
entry in the unaligned case; there was no unaligned multi-entry case.

> 3. How was the result checked: against a known-answer vector, or
>    by comparing with rsa-generic?

Against a known answer, not rsa-generic. I used the RSA-2048 public
key from crypto/testmgr.h and computed the expected 256-byte
big-endian result independently in Python:

    pow(int.from_bytes(b'\x11' * 256, 'big'), 65537, n)

The test also checks that bytes beyond the 256-byte result and guard
bytes outside the SG entries are unchanged, and that there is exactly
one final async completion. All 12 cases passed. Private operations
and other key sizes weren't covered by this run.

GitHub Copilot assisted with developing the regression test and
drafting this reply.

Thanks,
Jeff

---

diff --git a/drivers/crypto/caam/caam_rsa_test.c b/drivers/crypto/caam/caam_rsa_test.c
new file mode 100644
index 0000000000000..f6db2ba9b1d77
--- /dev/null
+++ b/drivers/crypto/caam/caam_rsa_test.c
@@ -0,0 +1,298 @@
+// SPDX-License-Identifier: GPL-2.0
+#define pr_fmt(fmt) "caam-rsa-test: " fmt
+
+#include <crypto/internal/akcipher.h>
+#include <linux/crypto.h>
+#include <linux/dma-mapping.h>
+#include <linux/init.h>
+#include <linux/mm.h>
+#include <linux/module.h>
+#include <linux/scatterlist.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "caampkc.h"
+
+#define RSA_TEST_SIZE	256
+#define RSA_TEST_MAX_SG	3
+#define RSA_TEST_GUARD	0xa5
+
+static bool run;
+module_param(run, bool, 0400);
+MODULE_PARM_DESC(run, "Run the temporary RSA alias tests (default: false)");
+
+static unsigned int iterations = 1;
+module_param(iterations, uint, 0400);
+MODULE_PARM_DESC(iterations, "Repetitions per case, from 1 to 1000 (default: 1)");
+
+/* RSA-2048 modulus and exponent from crypto/testmgr.h. */
+static const u8 rsa_test_key[] =
+	"\x30\x82\x01\x0a\x02\x82\x01\x01\x00\xdb\x10\x1a\xc2\xa3\xf1\xdc"
+	"\xff\x13\x6b\xed\x44\xdf\xf0\x02\x6d\x13\xc7\x88\xda\x70\x6b\x54"
+	"\xf1\xe8\x27\xdc\xc3\x0f\x99\x6a\xfa\xc6\x67\xff\x1d\x1e\x3c\x1d"
+	"\xc1\xb5\x5f\x6c\xc0\xb2\x07\x3a\x6d\x41\xe4\x25\x99\xac\xfc\xd2"
+	"\x0f\x02\xd3\xd1\x54\x06\x1a\x51\x77\xbd\xb6\xbf\xea\xa7\x5c\x06"
+	"\xa9\x5d\x69\x84\x45\xd7\xf5\x05\xba\x47\xf0\x1b\xd7\x2b\x24\xec"
+	"\xcb\x9b\x1b\x10\x8d\x81\xa0\xbe\xb1\x8c\x33\xe4\x36\xb8\x43\xeb"
+	"\x19\x2a\x81\x8d\xde\x81\x0a\x99\x48\xb6\xf6\xbc\xcd\x49\x34\x3a"
+	"\x8f\x26\x94\xe3\x28\x82\x1a\x7c\x8f\x59\x9f\x45\xe8\x5d\x1a\x45"
+	"\x76\x04\x56\x05\xa1\xd0\x1b\x8c\x77\x6d\xaf\x53\xfa\x71\xe2\x67"
+	"\xe0\x9a\xfe\x03\xa9\x85\xd2\xc9\xaa\xba\x2a\xbc\xf4\xa0\x08\xf5"
+	"\x13\x98\x13\x5d\xf0\xd9\x33\x34\x2a\x61\xc3\x89\x55\xf0\xae\x1a"
+	"\x9c\x22\xee\x19\x05\x8d\x32\xfe\xec\x9c\x84\xba\xb7\xf9\x6c\x3a"
+	"\x4f\x07\xfc\x45\xeb\x12\xe5\x7b\xfd\x55\xe6\x29\x69\xd1\xc2\xe8"
+	"\xb9\x78\x59\xf6\x79\x10\xc6\x4e\xeb\x6a\x5e\xb9\x9a\xc7\xc4\x5b"
+	"\x63\xda\xa3\x3f\x5e\x92\x7a\x81\x5e\xd6\xb0\xe2\x62\x8f\x74\x26"
+	"\xc2\x0c\xd3\x9a\x17\x47\xe6\x8e\xab\x02\x03\x01\x00\x01";
+
+/* pow(int.from_bytes(b'\x11' * 256, 'big'), 65537, n), big-endian. */
+static const u8 rsa_test_expected[] =
+	"\xd7\xa9\x4b\x53\xef\x7d\x8f\x16\x2b\x1e\x91\xe5\x79\x8a\x07\x1b"
+	"\x51\x56\x15\x42\x4e\xa7\x17\x8f\x1d\xda\xdc\x44\x1c\x84\x55\x0d"
+	"\xde\xcd\xad\x95\xd4\xdc\x4f\xdf\xa4\x7e\x22\xa2\x43\x0f\x6b\x6f"
+	"\x5d\x41\x68\x01\x87\xe6\xdc\x5a\x6e\xeb\x08\xaa\xd6\xcb\x62\x74"
+	"\x42\x89\xc9\x09\xaa\x83\x12\x6c\x86\xd5\xdc\xa1\x5d\x6a\xf7\x2e"
+	"\xd9\x7c\x5a\x3e\x7b\x42\x89\x84\x8c\x40\xd4\x0e\x89\x45\x85\xf9"
+	"\x5b\xf7\xa8\xc8\x46\xe0\xd5\x14\x25\x3e\x80\xf0\x01\x69\x49\x0f"
+	"\x0f\x12\x19\x1b\xbf\x6a\x55\x60\x80\x64\xf9\xb5\x49\x82\x0e\x59"
+	"\x2c\x91\xed\x5e\x4d\xe6\xc3\x4e\xca\x36\xa8\xa8\x6c\x8c\x72\x68"
+	"\x22\x63\x56\x0c\x16\xd1\xf4\xce\x5d\x7e\xe8\x3c\xa4\xf7\x93\x65"
+	"\xb0\x07\x8d\xcf\x55\x92\xe8\x72\xdc\x7b\xc9\x45\xec\xf5\xb5\x73"
+	"\x0c\x79\x47\xce\x65\x8d\xb2\xf6\xfc\xaf\x11\x33\xde\x83\x27\xa6"
+	"\xad\xb9\x05\xcf\x68\x1e\xb4\xd9\xc1\xdd\x00\x27\xc0\x1f\xd4\x9d"
+	"\xcf\x68\x07\x20\x05\x94\x00\x6f\x28\x98\x85\x1f\x78\x0a\x94\x4b"
+	"\xac\x4f\x5b\xd7\x67\xc5\x47\x50\x0a\xcc\x08\xf1\x1a\x55\xbd\x84"
+	"\x63\xdd\x83\x12\xb5\x9c\x17\xde\x3f\xea\xfa\xb3\x03\x6b\xa3\x7f";
+
+struct rsa_test_case {
+	const char *name;
+	unsigned int lengths[RSA_TEST_MAX_SG];
+	unsigned int nents;
+	unsigned int prefix;
+	unsigned int offset;
+	bool bounce;
+};
+
+struct rsa_test_completion {
+	struct crypto_wait wait;
+	unsigned int callbacks;
+};
+
+static void rsa_test_done(void *data, int err)
+{
+	struct rsa_test_completion *result = data;
+
+	if (err == -EINPROGRESS)
+		return;
+
+	result->callbacks++;
+	result->wait.err = err;
+	complete(&result->wait.completion);
+}
+
+static int rsa_test_one(struct crypto_akcipher *tfm,
+			const struct rsa_test_case *test, bool backlog)
+{
+	struct page *pages[RSA_TEST_MAX_SG] = {};
+	struct scatterlist sg[RSA_TEST_MAX_SG];
+	struct rsa_test_completion result = {};
+	struct akcipher_request *req = NULL;
+	struct caam_rsa_req_ctx *req_ctx;
+	const char *reason = "allocation";
+	u8 *before = NULL, *after = NULL;
+	unsigned int total = 0, i;
+	int submitted = 0, err = -ENOMEM;
+
+	crypto_init_wait(&result.wait);
+	sg_init_table(sg, test->nents);
+	for (i = 0; i < test->nents; i++) {
+		pages[i] = alloc_page(GFP_KERNEL);
+		if (!pages[i])
+			goto out;
+		memset(page_address(pages[i]), RSA_TEST_GUARD, PAGE_SIZE);
+		sg_set_page(&sg[i], pages[i], test->lengths[i], test->offset);
+		total += test->lengths[i];
+	}
+
+	before = kmalloc(total, GFP_KERNEL);
+	after = kmalloc(total, GFP_KERNEL);
+	req = akcipher_request_alloc(tfm, GFP_KERNEL);
+	if (!before || !after || !req)
+		goto out;
+
+	memset(before, RSA_TEST_GUARD, total);
+	memset(before, 0, test->prefix);
+	memset(before + test->prefix, 0x11, RSA_TEST_SIZE);
+	reason = "input scatterlist copy";
+	err = -EFAULT;
+	if (sg_copy_from_buffer(sg, test->nents, before, total) != total)
+		goto out;
+
+	akcipher_request_set_callback(req, CRYPTO_TFM_REQ_MAY_SLEEP |
+				      (backlog ? CRYPTO_TFM_REQ_MAY_BACKLOG : 0),
+				      rsa_test_done, &result);
+	akcipher_request_set_crypt(req, sg, sg, RSA_TEST_SIZE + test->prefix,
+				   total);
+	submitted = crypto_akcipher_encrypt(req);
+	reason = "RSA operation";
+	err = crypto_wait_req(submitted, &result.wait);
+	if (err)
+		goto out;
+
+	reason = "asynchronous completion";
+	err = -EINVAL;
+	if ((submitted != -EINPROGRESS && submitted != -EBUSY) ||
+	    result.callbacks != 1)
+		goto out;
+
+	req_ctx = akcipher_request_ctx(req);
+	reason = "mapping path (shared/bounce or advanced source)";
+	if (req->src != sg || req->dst != sg ||
+	    req_ctx->fixup_dst != (test->bounce ? &req_ctx->dst : sg) ||
+	    (req_ctx->fixup_src != sg) != !!test->prefix ||
+	    req_ctx->bounce_buf)
+		goto out;
+
+	reason = "output scatterlist copy";
+	err = -EFAULT;
+	if (sg_copy_to_buffer(sg, test->nents, after, total) != total)
+		goto out;
+
+	reason = "RSA known answer or trailing destination bytes";
+	err = -EBADMSG;
+	if (memcmp(after, rsa_test_expected, RSA_TEST_SIZE) ||
+	    memcmp(after + RSA_TEST_SIZE, before + RSA_TEST_SIZE,
+		   total - RSA_TEST_SIZE))
+		goto out;
+
+	reason = "guard bytes outside scatterlist entries";
+	for (i = 0; i < test->nents; i++) {
+		u8 *buf = page_address(pages[i]);
+		unsigned int end = test->offset + test->lengths[i];
+
+		if (memchr_inv(buf, RSA_TEST_GUARD, test->offset) ||
+		    memchr_inv(buf + end, RSA_TEST_GUARD, PAGE_SIZE - end))
+			goto out;
+	}
+	err = 0;
+out:
+	if (err)
+		pr_err("%s: %s failed: %d (submit=%d callbacks=%u)\n",
+		       test->name, reason, err, submitted, result.callbacks);
+	akcipher_request_free(req);
+	kfree(after);
+	kfree(before);
+	for (i = 0; i < test->nents; i++)
+		if (pages[i])
+			__free_page(pages[i]);
+	return err;
+}
+
+static int __init caam_rsa_test_init(void)
+{
+	unsigned int align = dma_get_cache_alignment();
+	struct rsa_test_case tests[] = {
+		{
+			.name = "single-entry-long-dst",
+			.lengths = { RSA_TEST_SIZE + align },
+			.nents = 1,
+		}, {
+			.name = "two-entry",
+			.lengths = { RSA_TEST_SIZE / 2, RSA_TEST_SIZE / 2 },
+			.nents = 2,
+			.bounce = true,
+		}, {
+			.name = "three-entry-long-dst",
+			.lengths = { RSA_TEST_SIZE / 2, RSA_TEST_SIZE / 2, align },
+			.nents = 3,
+			.bounce = true,
+		}, {
+			.name = "advanced-within-entry",
+			.lengths = { RSA_TEST_SIZE + align },
+			.nents = 1,
+			.prefix = align,
+			.bounce = true,
+		}, {
+			.name = "advanced-to-next-entry",
+			.lengths = { align, RSA_TEST_SIZE },
+			.nents = 2,
+			.prefix = align,
+			.bounce = true,
+		}, {
+			.name = "unaligned-entry",
+			.lengths = { RSA_TEST_SIZE + align },
+			.nents = 1,
+			.offset = 1,
+			.bounce = true,
+		},
+	};
+	struct crypto_akcipher *tfm;
+	unsigned int i, j, backlog;
+	int err;
+
+	if (!run) {
+		pr_info("disabled; enable with caam_rsa_test.run=1\n");
+		return 0;
+	}
+	if (!iterations || iterations > 1000)
+		return -EINVAL;
+	if (!align || !IS_ALIGNED(RSA_TEST_SIZE / 2, align) ||
+	    RSA_TEST_SIZE + align + 1 > PAGE_SIZE) {
+		pr_err("unsupported DMA cache alignment: %u\n", align);
+		return -EOPNOTSUPP;
+	}
+
+	tfm = crypto_alloc_akcipher("rsa-caam", 0, 0);
+	if (IS_ERR(tfm)) {
+		pr_err("rsa-caam unavailable: %ld (no software fallback)\n",
+		       PTR_ERR(tfm));
+		return PTR_ERR(tfm);
+	}
+
+	err = crypto_akcipher_set_pub_key(tfm, rsa_test_key,
+					 sizeof(rsa_test_key) - 1);
+	if (err)
+		goto out;
+	if (crypto_akcipher_maxsize(tfm) != RSA_TEST_SIZE) {
+		err = -EINVAL;
+		goto out;
+	}
+
+	pr_info("starting RSA-2048 alias tests, alignment=%u iterations=%u\n",
+		align, iterations);
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
+		for (backlog = 0; backlog < 2; backlog++) {
+			for (j = 0; j < iterations; j++) {
+				err = rsa_test_one(tfm, &tests[i], backlog);
+				if (err) {
+					pr_err("FAIL: %s queue=%s iteration=%u\n",
+					       tests[i].name,
+					       backlog ? "backlog" : "direct",
+					       j + 1);
+					goto out;
+				}
+			}
+			pr_info("PASS: %s queue=%s path=%s source=%s\n",
+				tests[i].name, backlog ? "backlog" : "direct",
+				tests[i].bounce ? "bounce" : "shared",
+				tests[i].prefix ? "advanced" : "original");
+		}
+	}
+	pr_info("ALL PASS: %zu cases, %u RSA operations\n",
+		ARRAY_SIZE(tests) * 2, (unsigned int)ARRAY_SIZE(tests) *
+		2 * iterations);
+out:
+	if (err)
+		pr_err("suite failed: %d\n", err);
+	crypto_free_akcipher(tfm);
+	return err;
+}
+late_initcall(caam_rsa_test_init);
+
+static void __exit caam_rsa_test_exit(void)
+{
+}
+module_exit(caam_rsa_test_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Temporary CAAM RSA in-place DMA hardware regression test");
